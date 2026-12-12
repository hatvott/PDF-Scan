import 'package:shared_preferences/shared_preferences.dart';

enum SupportPrompt { none, rate, donate }

const kExportCountKey = 'support_export_count';
const kRatePromptedKey = 'support_rate_prompted';
const kDonateLastMsKey = 'support_donate_last_ms';
const kDonateLastCountKey = 'support_donate_last_count';

/// Min exports and days between two donate invitations.
const kDonateEveryExports = 5;
const kDonateEveryDays = 7;

/// Decides what to show after a successful export.
/// Export 1: ask for a 5-star rating once. From export 2: a donate invitation,
/// at most once per [kDonateEveryDays] days and per [kDonateEveryExports]
/// exports (the longer wait wins). Never blocks the export.
class PromptPolicy {
  PromptPolicy(this._prefs, {DateTime Function()? now})
      : _now = now ?? DateTime.now;

  final SharedPreferences _prefs;
  final DateTime Function() _now;

  int get exportCount => _prefs.getInt(kExportCountKey) ?? 0;

  /// Call once per successful export; returns the prompt to show.
  Future<SupportPrompt> onExportSuccess() async {
    final count = exportCount + 1;
    await _prefs.setInt(kExportCountKey, count);

    if (!(_prefs.getBool(kRatePromptedKey) ?? false)) {
      await _prefs.setBool(kRatePromptedKey, true);
      return SupportPrompt.rate;
    }
    if (count < 2) return SupportPrompt.none;

    final lastMs = _prefs.getInt(kDonateLastMsKey);
    final lastCount = _prefs.getInt(kDonateLastCountKey) ?? 0;
    final nowDt = _now();
    if (lastMs != null) {
      final days = nowDt
          .difference(DateTime.fromMillisecondsSinceEpoch(lastMs))
          .inDays;
      if (days < kDonateEveryDays || count - lastCount < kDonateEveryExports) {
        return SupportPrompt.none;
      }
    }
    await _prefs.setInt(kDonateLastMsKey, nowDt.millisecondsSinceEpoch);
    await _prefs.setInt(kDonateLastCountKey, count);
    return SupportPrompt.donate;
  }
}
