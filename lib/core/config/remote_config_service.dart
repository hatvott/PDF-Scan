// lib/core/config/remote_config_service.dart
import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig? _rc;

  /// Live instance backed by [FirebaseRemoteConfig]. Requires Firebase to be
  /// initialised before calling.
  RemoteConfigService(FirebaseRemoteConfig rc) : _rc = rc;

  /// Fallback instance used when Firebase is unavailable (e.g. placeholder
  /// credentials in dev builds). All getters return the compile-time defaults.
  RemoteConfigService.defaults() : _rc = null;

  static const _defaults = <String, dynamic>{
    'default_output_quality': 'balanced',
    'enable_batch_scan': true,
    'enable_ai_clean': false,
  };

  static Future<RemoteConfigService> create() async {
    final rc = FirebaseRemoteConfig.instance;
    await rc.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: const Duration(hours: 1),
    ));
    await rc.setDefaults(_defaults);
    try {
      await rc.fetchAndActivate();
    } catch (_) {
      // Offline — defaults apply, app continues normally
    }
    return RemoteConfigService(rc);
  }

  // Helpers: fall back to compile-time defaults when Firebase is unavailable.
  String _str(String key) =>
      _rc?.getString(key) ?? (_defaults[key] as String);
  bool _bool(String key) =>
      _rc?.getBool(key) ?? (_defaults[key] as bool);

  // Settings defaults
  String get defaultOutputQuality => _str('default_output_quality');

  // Feature flags
  bool get enableBatchScan => _bool('enable_batch_scan');
  bool get enableAiClean => _bool('enable_ai_clean');

}
