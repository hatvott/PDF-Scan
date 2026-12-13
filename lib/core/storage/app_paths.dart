import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Stored paths are absolute, but the iOS app container path changes after a
/// reinstall or update. [resolve] re-bases a stored path onto the current
/// documents folder so older documents still open.
class AppPaths {
  static String? _docs;

  static Future<void> init() async {
    _docs = (await getApplicationDocumentsDirectory()).path;
  }

  static String resolve(String stored) {
    if (File(stored).existsSync()) return stored;
    final docs = _docs;
    if (docs == null) return stored;
    final moved = p.join(docs, 'thumbs', p.basename(stored));
    if (stored.contains('thumbs') && File(moved).existsSync()) return moved;
    final flat = p.join(docs, p.basename(stored));
    return File(flat).existsSync() ? flat : stored;
  }

  /// Small JPEG of the first page, kept in the documents folder (the scanner
  /// output lives in the temp folder, which the system clears). Null on error.
  static Future<String?> saveThumbnail(String source, String id) async {
    try {
      final docs = _docs ?? (await getApplicationDocumentsDirectory()).path;
      final dir = Directory(p.join(docs, 'thumbs'))..createSync(recursive: true);
      final target = p.join(dir.path, '$id.jpg');
      await compute(_makeThumb, [source, target]);
      return File(target).existsSync() ? target : null;
    } catch (_) {
      return null;
    }
  }

  static void _makeThumb(List<String> args) {
    final decoded = img.decodeImage(File(args[0]).readAsBytesSync());
    if (decoded == null) return;
    final small = img.copyResize(img.bakeOrientation(decoded), width: 360);
    File(args[1]).writeAsBytesSync(img.encodeJpg(small, quality: 80));
  }
}
