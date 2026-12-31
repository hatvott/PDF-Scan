import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../ocr/ocr_service.dart';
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

/// Pages compressed at once: one per CPU core, 3 to 8.
final int _parallelPages = Platform.numberOfProcessors.clamp(3, 8);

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
    // Each rung is smaller than the last, so resize from the previous rung
    // instead of the full-size photo every time.
    var current = image;
    var currentSide = max(image.width, image.height);
    for (final (side, quality) in _ladder) {
      if (side < currentSide) {
        current = current.width >= current.height
            ? img.copyResize(current,
                width: side, interpolation: img.Interpolation.average)
            : img.copyResize(current,
                height: side, interpolation: img.Interpolation.average);
        currentSide = side;
      }
      out = img.encodeJpg(current, quality: quality);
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
    List<OcrPage?>? ocr,
  }) async {
    final doc = pw.Document(compress: true);
    final font = (ocr != null && ocr.any((o) => o != null && !o.isEmpty))
        ? await _textFont()
        : null;
    final cap = preset.maxBytes;
    var remaining = cap == null ? 0 : cap - _fileOverhead;

    // Pages compress several at a time in parallel isolates. Size-capped presets
    // work in waves: each wave gets an equal share of what is left, and bytes
    // saved by small pages flow to the next wave.
    final prepared = <int, Uint8List>{};
    Future<void> prepare(int from, int to) {
      final budget = cap == null
          ? null
          : remaining ~/ (imagePaths.length - from) - _pageOverhead;
      return Future.wait([
        for (var k = from; k < to; k++)
          Isolate.run(() async => compressPage(
              await File(imagePaths[k]).readAsBytes(), preset,
              budget: budget)).then((b) => prepared[k] = b),
      ]).then((_) {
        for (var k = from; k < to; k++) {
          remaining -= prepared[k]!.length + _pageOverhead;
        }
      });
    }

    for (var i = 0; i < imagePaths.length; i++) {
      if (!prepared.containsKey(i)) {
        await prepare(i, min(i + _parallelPages, imagePaths.length));
      }
      final bytes = prepared.remove(i)!;

      // No dpi: with one, the pdf package resamples and stores raw pixels
      // instead of embedding the JPEG, which inflates the file many times.
      final memImage = pw.MemoryImage(bytes);
      final page = (ocr != null && i < ocr.length) ? ocr[i] : null;
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) => pw.Stack(children: [
            pw.Center(child: pw.Image(memImage, fit: pw.BoxFit.contain)),
            if (page != null && font != null)
              ..._textLayer(page, font, PdfPageFormat.a4),
          ]),
        ),
      );
    }
    return doc.save();
  }

  static pw.Font? _font;

  // Roboto covers Vietnamese; the built-in PDF fonts do not.
  static Future<pw.Font> _textFont() async => _font ??=
      pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Regular.ttf'));

  /// Invisible text placed over each recognized line, so the PDF can be
  /// searched and copied. [page] is laid over an image drawn with
  /// BoxFit.contain, centered on [format].
  static List<pw.Widget> _textLayer(
      OcrPage page, pw.Font font, PdfPageFormat format) {
    final scale = min(format.width / page.width, format.height / page.height);
    final dx = (format.width - page.width * scale) / 2;
    final dy = (format.height - page.height * scale) / 2;
    return [
      for (final l in page.lines)
        if (l.text.trim().isNotEmpty && l.box.height > 0)
          pw.Positioned(
            left: dx + l.box.left * scale,
            top: dy + l.box.top * scale,
            child: pw.Text(
              l.text,
              softWrap: false,
              style: pw.TextStyle(
                font: font,
                fontSize: max(l.box.height * scale * 0.85, 1),
                renderingMode: PdfTextRenderingMode.invisible,
              ),
            ),
          ),
    ];
  }

  /// Builds a PDF from [imagePaths], saves it to the app documents directory,
  /// and returns the saved file path. Never overwrites an existing file.
  /// [fileName] (with `.pdf`) replaces the default `Scan_date` name.
  static Future<String> build({
    required List<String> imagePaths,
    required CompressionPreset preset,
    List<OcrPage?>? ocr,
    String? fileName,
  }) async {
    final bytes =
        await buildBytes(imagePaths: imagePaths, preset: preset, ocr: ocr);
    final docsDir = await getApplicationDocumentsDirectory();
    final outPath =
        freePath(docsDir.path, fileName ?? FilenameGenerator.forScan());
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
