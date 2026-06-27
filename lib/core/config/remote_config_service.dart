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
    'points_install_bonus': 100,
    'points_per_page_cost': 1,
    'points_short_ad_reward': 5,
    'points_clip_ad_reward': 30,
    'points_low_threshold': 10,
    'default_auto_approve_delay': 3,
    'default_output_quality': 'balanced',
    'show_earn_strip_camera': true,
    'enable_batch_scan': true,
    'enable_ai_clean': false,
    'admob_rewarded_android': 'ca-app-pub-3940256099942544/5224354917',
    'admob_clip_android': 'ca-app-pub-3940256099942544/5354046379',
    'admob_rewarded_ios': 'ca-app-pub-3940256099942544/1712485313',
    'admob_clip_ios': 'ca-app-pub-3940256099942544/6978759866',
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
  int _int(String key) =>
      _rc?.getInt(key) ?? (_defaults[key] as int);
  String _str(String key) =>
      _rc?.getString(key) ?? (_defaults[key] as String);
  bool _bool(String key) =>
      _rc?.getBool(key) ?? (_defaults[key] as bool);

  // Points
  int get installBonus => _int('points_install_bonus');
  int get pageCost => _int('points_per_page_cost');
  int get shortAdReward => _int('points_short_ad_reward');
  int get clipAdReward => _int('points_clip_ad_reward');
  int get lowThreshold => _int('points_low_threshold');

  // Settings defaults
  int get defaultAutoApproveDelay => _int('default_auto_approve_delay');
  String get defaultOutputQuality => _str('default_output_quality');

  // Feature flags
  bool get showEarnStripInCamera => _bool('show_earn_strip_camera');
  bool get enableBatchScan => _bool('enable_batch_scan');
  bool get enableAiClean => _bool('enable_ai_clean');

  // Ad unit IDs
  String get rewardedAdUnitAndroid => _str('admob_rewarded_android');
  String get clipAdUnitAndroid => _str('admob_clip_android');
  String get rewardedAdUnitIos => _str('admob_rewarded_ios');
  String get clipAdUnitIos => _str('admob_clip_ios');
}
