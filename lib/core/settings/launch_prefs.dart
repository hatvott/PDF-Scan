import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/core_providers.dart';

/// Cài đặt hành vi khi mở app: tự mở camera hoặc tự mở quét lô.
/// Bật quét lô thì ưu tiên quét lô (xem [target]).
class LaunchPrefs {
  LaunchPrefs(this._prefs);
  final SharedPreferences _prefs;

  static const kAutoCamera = 'auto_open_camera';
  static const kAutoBatch = 'auto_open_batch';
  static const kAsked = 'launch_prefs_asked';

  bool get autoCamera => _prefs.getBool(kAutoCamera) ?? false;
  bool get autoBatch => _prefs.getBool(kAutoBatch) ?? false;
  bool get asked => _prefs.getBool(kAsked) ?? false;

  Future<void> setAutoCamera(bool v) => _prefs.setBool(kAutoCamera, v);
  Future<void> setAutoBatch(bool v) => _prefs.setBool(kAutoBatch, v);
  Future<void> markAsked() => _prefs.setBool(kAsked, true);

  /// Việc cần tự mở khi mở app nguội; quét lô ưu tiên hơn camera.
  LaunchTarget get target => autoBatch
      ? LaunchTarget.batch
      : (autoCamera ? LaunchTarget.camera : LaunchTarget.none);
}

enum LaunchTarget { none, camera, batch }

final launchPrefsProvider =
    Provider<LaunchPrefs>((ref) => LaunchPrefs(ref.watch(sharedPrefsProvider)));
