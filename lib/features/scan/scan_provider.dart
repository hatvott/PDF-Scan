import 'dart:io';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'platform/android_scanner_channel.dart';
import 'platform/ios_scanner_channel.dart';

part 'scan_provider.g.dart';

enum ScanStatus { idle, scanning, done, error }

@riverpod
class ScanSession extends _$ScanSession {
  @override
  ScanStatus build() => ScanStatus.idle;

  /// Invokes the correct native scanner channel based on the current platform.
  ///
  /// Returns the list of scanned image file paths on success.
  /// Returns an empty list when the user cancels.
  /// Sets state to [ScanStatus.error] on unexpected failure.
  Future<List<String>> scan({int? maxPages}) async {
    state = ScanStatus.scanning;
    try {
      final paths = Platform.isAndroid
          ? await AndroidScannerChannel.startScan()
          : await IosScannerChannel.startScan(maxPages: maxPages);

      if (paths.isEmpty) {
        // User cancelled — return to idle so the screen stays usable.
        state = ScanStatus.idle;
        return [];
      }

      state = ScanStatus.done;
      return paths;
    } on PlatformException catch (e) {
      // Treat user cancellation codes as a silent cancel, not an error.
      const cancelCodes = {'user_cancelled', 'CANCELLED'};
      if (cancelCodes.contains(e.code)) {
        state = ScanStatus.idle;
        return [];
      }
      state = ScanStatus.error;
      return [];
    } catch (_) {
      state = ScanStatus.error;
      return [];
    }
  }
}
