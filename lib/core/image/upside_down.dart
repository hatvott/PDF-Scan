import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image/image.dart' as img;

/// Detects pages scanned upside down (180 degrees) by comparing how much text
/// the on-device recognizer reads in both orientations. Runs only on the main
/// isolate (platform channel) and only on Android/iOS.
class UpsideDown {
  /// True when [original] text amount is clearly lower than [flipped].
  static bool shouldFlip(int original, int flipped) =>
      flipped >= 20 && flipped > original * 1.5;

  static Future<int> _chars(TextRecognizer r, String path) async {
    final t = await r.processImage(InputImage.fromFilePath(path));
    return t.text.replaceAll(RegExp(r'\s'), '').length;
  }

  /// Returns the path of a corrected copy, or [path] when upright / unsure.
  static Future<String> fix(String path) async {
    // iOS: VisionKit already orients pages; skipped to avoid the native
    // text recognizer and a heavy full-size decode right after scanning.
    if (kIsWeb || !Platform.isAndroid) return path;
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final decoded = img.decodeImage(await File(path).readAsBytes());
      if (decoded == null) return path;
      final turned = img.copyRotate(decoded, angle: 180);
      final dot = path.lastIndexOf('.');
      final target = '${dot < 0 ? path : path.substring(0, dot)}_r.jpg';
      await File(target).writeAsBytes(img.encodeJpg(turned, quality: 92));
      final a = await _chars(recognizer, path);
      final b = await _chars(recognizer, target);
      if (shouldFlip(a, b)) return target;
      await File(target).delete();
      return path;
    } catch (_) {
      return path;
    } finally {
      await recognizer.close();
    }
  }
}
