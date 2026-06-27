// lib/core/services/points_service.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/remote_config_service.dart';

class PointsNotifier extends StateNotifier<int> {
  static const _key = 'scan_points';

  final SharedPreferences _prefs;
  final RemoteConfigService _rc;

  PointsNotifier(this._prefs, this._rc)
      : super(_prefs.getInt(_key) ?? _rc.installBonus);

  bool canScan(int pages) => state >= pages * _rc.pageCost;

  bool get isLow => state < _rc.lowThreshold;

  Future<void> deductForScan(int pages) async {
    final next = (state - pages * _rc.pageCost).clamp(0, 999999);
    state = next;
    await _prefs.setInt(_key, next);
  }

  Future<void> addPoints(int amount) async {
    final next = state + amount;
    state = next;
    await _prefs.setInt(_key, next);
  }
}
