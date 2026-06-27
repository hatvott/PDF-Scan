import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_frequency_controller.dart';

class AdManager {
  // Singleton — ensures _exportCount accumulates across ExportScreen pushes.
  static final AdManager _instance = AdManager._internal();
  factory AdManager() => _instance;
  AdManager._internal();

  // TODO: Replace with production ad unit IDs from AdMob console
  static const _bannerUnitAndroid = 'ca-app-pub-3940256099942544/6300978111'; // test
  static const _bannerUnitIos = 'ca-app-pub-3940256099942544/2934735716'; // test
  static const _interstitialUnitAndroid = 'ca-app-pub-3940256099942544/1033173712'; // test
  static const _interstitialUnitIos = 'ca-app-pub-3940256099942544/4411468910'; // test

  static String get _bannerUnit =>
      defaultTargetPlatform == TargetPlatform.android
          ? _bannerUnitAndroid
          : _bannerUnitIos;

  static String get _interstitialUnit =>
      defaultTargetPlatform == TargetPlatform.android
          ? _interstitialUnitAndroid
          : _interstitialUnitIos;

  final _frequencyController = AdFrequencyController();
  bool _isAdFree = false;

  void setAdFree(bool value) => _isAdFree = value;
  void recordExport() => _frequencyController.recordExport();

  Future<BannerAd?> loadBannerAd(AdSize size) async {
    if (_isAdFree) return null;
    final completer = Completer<BannerAd?>();
    BannerAd(
      adUnitId: _bannerUnit,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) => completer.complete(ad as BannerAd),
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          completer.complete(null);
        },
      ),
    ).load();
    return completer.future;
  }

  /// Call only from ExportSuccessScreen. Never from scan/crop/enhance/review.
  Future<void> showInterstitialIfEligible() async {
    if (_isAdFree) return;
    if (!_frequencyController.canShowInterstitial()) return;

    await InterstitialAd.load(
      adUnitId: _interstitialUnit,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.show();
          _frequencyController.recordInterstitialShown();
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }
}
