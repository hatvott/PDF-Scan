import 'package:flutter/services.dart';

class IosScannerChannel {
  static const _channel = MethodChannel('com.vhs.freepdfscanner/scanner');

  /// Calls the native VNDocumentCameraViewController via VisionKit.
  /// Returns a list of scanned image file paths.
  /// Returns [] when the user cancels. Throws [PlatformException] on failure.
  /// VisionKit has no page limit, so [maxPages] cuts the result in Dart.
  static Future<List<String>> startScan({int? maxPages}) async {
    final result = await _channel.invokeListMethod<String>('startScan');
    final paths = result ?? <String>[];
    if (maxPages != null && paths.length > maxPages) {
      return paths.sublist(0, maxPages);
    }
    return paths;
  }
}
