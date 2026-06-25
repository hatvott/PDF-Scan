import 'package:flutter/services.dart';

class IosScannerChannel {
  static const _channel = MethodChannel('com.evotek.freepdfscanner/scanner');

  /// Calls the native VNDocumentCameraViewController via VisionKit.
  /// Returns a list of scanned image file paths.
  /// Throws [PlatformException] on failure or user cancellation.
  static Future<List<String>> startScan() async {
    final result = await _channel.invokeListMethod<String>('startScan');
    return result ?? [];
  }
}
