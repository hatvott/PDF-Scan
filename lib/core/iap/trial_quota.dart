import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/core_providers.dart';

/// Free trial allowance in scanned pages. Change it here only.
const kTrialPages = 50;

/// Pages one scanner session can capture (ML Kit batch limit).
const kScanSessionMax = 50;

const kTrialPagesUsedKey = 'trial_pages_used';

/// Counts scanned pages against [kTrialPages]. Subscribers are never
/// limited (see [canScanProvider]); existing documents stay viewable and
/// shareable when the allowance is used up.
class TrialQuota extends StateNotifier<int> {
  TrialQuota(this._prefs, {this.limit = kTrialPages})
      : super(_prefs.getInt(kTrialPagesUsedKey) ?? 0);

  final SharedPreferences _prefs;
  final int limit;

  int get used => state;
  int get remaining => (limit - state).clamp(0, limit);
  bool get exhausted => remaining == 0;

  /// Adds [pages] scanned pages to the counter and persists it.
  Future<void> record(int pages) async {
    if (pages <= 0) return;
    state += pages;
    await _prefs.setInt(kTrialPagesUsedKey, state);
  }
}

final trialQuotaProvider = StateNotifierProvider<TrialQuota, int>(
  (ref) => TrialQuota(ref.watch(sharedPrefsProvider)),
);

/// Pages a new scan session may capture: unlimited (up to [sessionMax])
/// for subscribers, otherwise what is left of the trial. 0 means blocked.
int scanBudget({
  required bool isPro,
  required int remaining,
  int sessionMax = kScanSessionMax,
}) =>
    isPro ? sessionMax : remaining.clamp(0, sessionMax);
