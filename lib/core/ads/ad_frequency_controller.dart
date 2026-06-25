class AdFrequencyController {
  static const _cooldownMinutes = 3;
  int _exportCount = 0;
  DateTime? _lastInterstitialTime;

  bool canShowInterstitial() {
    if (_exportCount < 2) return false;
    if (_lastInterstitialTime != null) {
      final elapsed = DateTime.now().difference(_lastInterstitialTime!);
      if (elapsed.inMinutes < _cooldownMinutes) return false;
    }
    return true;
  }

  void recordExport() => _exportCount++;
  void recordInterstitialShown() => _lastInterstitialTime = DateTime.now();
}
