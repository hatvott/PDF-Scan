import 'dart:io';
import 'dart:ui' show Rect;

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image/image.dart' as img;

/// One recognized line, box in image pixels.
class OcrLine {
  const OcrLine(this.text, this.box);
  final String text;
  final Rect box;
}

/// OCR result of one page image.
class OcrPage {
  const OcrPage({required this.width, required this.height, required this.lines});
  final double width;
  final double height;
  final List<OcrLine> lines;

  bool get isEmpty => lines.isEmpty;
}

/// On-device OCR (ML Kit, Android and iOS). Nothing leaves the device.
class OcrService {
  /// Reads [path]. Returns null on unsupported platforms or on error.
  Future<OcrPage?> recognize(String path) async {
    if (kIsWeb || !(Platform.isAndroid || Platform.isIOS)) return null;
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final size = await _size(path);
      if (size == null) return null;
      final text = await recognizer.processImage(InputImage.fromFilePath(path));
      return OcrPage(
        width: size.$1,
        height: size.$2,
        lines: [
          for (final b in text.blocks)
            for (final l in b.lines) OcrLine(l.text, l.boundingBox),
        ],
      );
    } catch (_) {
      return null;
    } finally {
      await recognizer.close();
    }
  }

  static Future<(double, double)?> _size(String path) async {
    final bytes = await File(path).readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    final baked = img.bakeOrientation(decoded);
    return (baked.width.toDouble(), baked.height.toDouble());
  }
}

/// Builds a file name (without extension) from the first readable line of
/// page 1. Returns null when nothing usable was read, so the caller keeps the
/// default `Scan_date` name.
String? suggestFileName(OcrPage? firstPage, DateTime now, {int maxChars = 40}) {
  if (firstPage == null) return null;
  for (final line in firstPage.lines) {
    final cleaned = line.text
        .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final letters = RegExp(r'\p{L}', unicode: true).allMatches(cleaned).length;
    if (letters < 3) continue;
    var title = cleaned.length > maxChars
        ? cleaned.substring(0, maxChars).trimRight()
        : cleaned;
    title = title.replaceAll(' ', '_').replaceAll(RegExp(r'^[._]+|[._]+$'), '');
    if (title.isEmpty) continue;
    final d = '${now.year}-${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    return '${title}_$d';
  }
  return null;
}
