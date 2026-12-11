import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../utils/filename_generator.dart';

enum CompressionPreset {
  bestQuality,
  balanced,
  smallFile,
  emailSize,
  under2mb,
  under5mb,
}

extension CompressionPresetX on CompressionPreset {
  /// Hard cap per PDF file, or null for the quality-based presets.
  int? get maxBytes => switch (this) {
        CompressionPreset.under2mb => 2 * 1024 * 1024,
        CompressionPreset.under5mb => 5 * 1024 * 1024,
        _ => null,
      };

  String get displayName => switch (this) {
        CompressionPreset.bestQuality => 'Best Quality',
        CompressionPreset.balanced => 'Balanced',
        CompressionPreset.smallFile => 'Small File',
        CompressionPreset.emailSize => 'Email Size',
        CompressionPreset.under2mb => 'Under 2 MB',
        CompressionPreset.under5mb => 'Under 5 MB',
      };

  /// Estimated bytes per page used for size previews in the UI.
  int get estimatedBytesPerPage => switch (this) {
        CompressionPreset.bestQuality => 512000,
        CompressionPreset.balanced => 204800,
        CompressionPreset.smallFile => 102400,
        _ => 51200,
      };
}

/// (longest side in px, JPEG quality), from sharpest to smallest.
const _ladder = [
  (2480, 85),
  (2000, 75),
  (1654, 65),
  (1240, 55),
  (1000, 45),
  (800, 35),
  (600, 30),
];

/// PDF structure overhead, generous so a capped file stays under its cap.
const _fileOverhead = 8 * 1024;
const _pageOverhead = 2 * 1024;

Uint8List _encode(img.Image source, int maxSide, int quality) {
  var image = source;
  if (max(image.width, image.height) > maxSide) {
    image = image.width >= image.height
        ? img.copyResize(image,
            width: maxSide, interpolation: img.Interpolation.average)
        : img.copyResize(image,
            height: maxSide, interpolation: img.Interpolation.average);
  }
  return img.encodeJpg(image, quality: quality);
}

/// Re-encodes one page for [preset]. [budget] is the page's byte allowance for
/// size-capped presets. Returns the smallest rung if nothing fits.
Uint8List compressPage(Uint8List bytes, CompressionPreset preset,
    {int? budget}) {
  if (preset == CompressionPreset.bestQuality) return bytes;
  if (budget != null && bytes.length <= budget) return bytes;

  final decoded = img.decodeImage(bytes);
  if (decoded == null) throw const FormatException('Unreadable page image');
  final image = img.bakeOrientation(decoded);

  if (budget != null) {
    late Uint8List out;
    for (final (side, quality) in _ladder) {
      out = _encode(image, side, quality);
      if (out.length <= budget) break;
    }
    return out;
  }

  final (side, quality) = switch (preset) {
    CompressionPreset.balanced => (2000, 80),
    CompressionPreset.smallFile => (1654, 60),
    _ => (1240, 40),
  };
  final out = _encode(image, side, quality);
  return out.length < bytes.length ? out : bytes;
}

abstract final class PdfBuilder {
  /// Builds the PDF bytes. No watermark is added under any condition.
  static Future<Uint8List> buildBytes({
    required List<String> imagePaths,
    required CompressionPreset preset,
  }) async {
    final doc = pw.Document(compress: true);
    final cap = preset.maxBytes;
    var remaining = cap == null ? 0 : cap - _fileOverhead;

    for (var i = 0; i < imagePaths.length; i++) {
      final path = imagePaths[i];
      // Bytes left over by earlier (smaller) pages go to the later ones.
      final budget = cap == null
          ? null
          : remaining ~/ (imagePaths.length - i) - _pageOverhead;
      final bytes = await Isolate.run(() async =>
          compressPage(await File(path).readAsBytes(), preset, budget: budget));
      remaining -= bytes.length + _pageOverhead;

      // No dpi: with one, the pdf package resamples and stores raw pixels
      // instead of embedding the JPEG, which inflates the file many times.
      final memImage = pw.MemoryImage(bytes);
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) => pw.Center(
            child: pw.Image(memImage, fit: pw.BoxFit.contain),
          ),
        ),
      );
    }
    return doc.save();
  }

  /// Builds a PDF from [imagePaths], saves it to the app documents directory,
  /// and returns the saved file path. Never overwrites an existing file.
  static Future<String> build({
    required List<String> imagePaths,
    required CompressionPreset preset,
  }) async {
    final bytes = await buildBytes(imagePaths: imagePaths, preset: preset);
    final docsDir = await getApplicationDocumentsDirectory();
    final outPath = freePath(docsDir.path, FilenameGenerator.forScan());
    await File(outPath).writeAsBytes(bytes);
    return outPath;
  }

  /// `dir/name.pdf`, or `name_2.pdf`, `name_3.pdf`... if taken.
  static String freePath(String dir, String filename) {
    var path = p.join(dir, filename);
    for (var n = 2; File(path).existsSync(); n++) {
      path = p.join(dir,
          '${p.basenameWithoutExtension(filename)}_$n${p.extension(filename)}');
    }
    return path;
  }
}
