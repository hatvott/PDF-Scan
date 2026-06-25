import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../utils/filename_generator.dart';

enum CompressionPreset { bestQuality, balanced, smallFile, emailSize }

extension CompressionPresetX on CompressionPreset {
  int get jpegQuality => switch (this) {
        CompressionPreset.bestQuality => 95,
        CompressionPreset.balanced => 80,
        CompressionPreset.smallFile => 60,
        CompressionPreset.emailSize => 40,
      };

  String get displayName => switch (this) {
        CompressionPreset.bestQuality => 'Best Quality',
        CompressionPreset.balanced => 'Balanced',
        CompressionPreset.smallFile => 'Small File',
        CompressionPreset.emailSize => 'Email Size',
      };

  /// Estimated bytes per page used for size previews in the UI.
  int get estimatedBytesPerPage => switch (this) {
        CompressionPreset.bestQuality => 512000,
        CompressionPreset.balanced => 204800,
        CompressionPreset.smallFile => 102400,
        CompressionPreset.emailSize => 51200,
      };
}

abstract final class PdfBuilder {
  /// Builds a PDF from [imagePaths], saves it to the app documents directory,
  /// and returns the saved file path.
  ///
  /// No watermark is added under any condition.
  static Future<String> build({
    required List<String> imagePaths,
    required CompressionPreset preset,
  }) async {
    final doc = pw.Document(compress: true);

    for (final path in imagePaths) {
      final bytes = await File(path).readAsBytes();
      final memImage = pw.MemoryImage(bytes, dpi: 150);
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) => pw.Center(
            child: pw.Image(memImage, fit: pw.BoxFit.contain),
          ),
        ),
      );
    }

    final docsDir = await getApplicationDocumentsDirectory();
    final filename = FilenameGenerator.forScan();
    final outPath = p.join(docsDir.path, filename);
    final outFile = File(outPath);
    await outFile.writeAsBytes(await doc.save());
    return outPath;
  }
}
