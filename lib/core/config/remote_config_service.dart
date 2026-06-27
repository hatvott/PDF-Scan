// lib/core/config/remote_config_service.dart
import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _rc;

  RemoteConfigService(this._rc);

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

  // Points
  int get installBonus => _rc.getInt('points_install_bonus');
  int get pageCost => _rc.getInt('points_per_page_cost');
  int get shortAdReward => _rc.getInt('points_short_ad_reward');
  int get clipAdReward => _rc.getInt('points_clip_ad_reward');
  int get lowThreshold => _rc.getInt('points_low_threshold');

  // Settings defaults
  int get defaultAutoApproveDelay => _rc.getInt('default_auto_approve_delay');
  String get defaultOutputQuality => _rc.getString('default_output_quality');

  // Feature flags
  bool get showEarnStripInCamera => _rc.getBool('show_earn_strip_camera');
  bool get enableBatchScan => _rc.getBool('enable_batch_scan');
  bool get enableAiClean => _rc.getBool('enable_ai_clean');

  // Ad unit IDs
  String get rewardedAdUnitAndroid => _rc.getString('admob_rewarded_android');
  String get clipAdUnitAndroid => _rc.getString('admob_clip_android');
  String get rewardedAdUnitIos => _rc.getString('admob_rewarded_ios');
  String get clipAdUnitIos => _rc.getString('admob_clip_ios');
}
