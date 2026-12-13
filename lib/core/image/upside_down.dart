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

  /// Pages reading at least this many characters upright are not flipped,
  /// so the second recognition pass is skipped.
  static const _clearlyUpright = 400;

  /// Longest side of the copies given to the recognizer; enough to read text,
  /// far cheaper than the full-size photo.
  static const _probeSide = 1200;

  /// Decodes once off the UI thread and writes the upright and the 180 degree
  /// copies at probe size. Returns false when the image cannot be read.
  static bool _writeProbes(List<String> a) {
    final decoded = img.decodeImage(File(a[0]).readAsBytesSync());
    if (decoded == null) return false;
    var small = img.bakeOrientation(decoded);
    if (small.width >= small.height && small.width > _probeSide) {
      small = img.copyResize(small, width: _probeSide);
    } else if (small.height > small.width && small.height > _probeSide) {
      small = img.copyResize(small, height: _probeSide);
    }
    File(a[1]).writeAsBytesSync(img.encodeJpg(small, quality: 85));
    File(a[2]).writeAsBytesSync(
        img.encodeJpg(img.copyRotate(small, angle: 180), quality: 85));
    return true;
  }

  static void _rotateFull(List<String> a) {
    final decoded = img.decodeImage(File(a[0]).readAsBytesSync());
    if (decoded == null) return;
    final turned = img.copyRotate(img.bakeOrientation(decoded), angle: 180);
    File(a[1]).writeAsBytesSync(img.encodeJpg(turned, quality: 92));
  }

  /// Returns the path of a corrected copy, or [path] when upright / unsure.
  static Future<String> fix(String path) async {
    // iOS: VisionKit already orients pages; skipped to avoid the native
    // text recognizer and a heavy full-size decode right after scanning.
    if (kIsWeb || !Platform.isAndroid) return path;
    final dot = path.lastIndexOf('.');
    final stem = dot < 0 ? path : path.substring(0, dot);
    final probeUp = '${stem}_p0.jpg';
    final probeDown = '${stem}_p1.jpg';
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final ok = await compute(_writeProbes, [path, probeUp, probeDown]);
      if (!ok) return path;
      final a = await _chars(recognizer, probeUp);
      if (a >= _clearlyUpright) return path;
      final b = await _chars(recognizer, probeDown);
      if (!shouldFlip(a, b)) return path;
      final target = '${stem}_r.jpg';
      await compute(_rotateFull, [path, target]);
      return target;
    } catch (_) {
      return path;
    } finally {
      await recognizer.close();
      for (final f in [probeUp, probeDown]) {
        try {
          File(f).deleteSync();
        } catch (_) {}
      }
    }
  }
}
