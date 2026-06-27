// lib/core/services/ads_service.dart
import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../config/remote_config_service.dart';

class AdsService {
  final RemoteConfigService _rc;

  RewardedAd? _rewardedAd;
  RewardedInterstitialAd? _interstitialAd;

  bool _rewardedLoading = false;
  bool _interstitialLoading = false;

  AdsService(this._rc);

  String get _rewardedAdUnit =>
      Platform.isAndroid ? _rc.rewardedAdUnitAndroid : _rc.rewardedAdUnitIos;

  String get _clipAdUnit =>
      Platform.isAndroid ? _rc.clipAdUnitAndroid : _rc.clipAdUnitIos;

  Future<void> preloadRewardedAd() async {
    if (_rewardedAd != null || _rewardedLoading) return;
    _rewardedLoading = true;
    await RewardedAd.load(
      adUnitId: _rewardedAdUnit,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _rewardedLoading = false;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Rewarded load failed: $err');
          _rewardedLoading = false;
        },
      ),
    );
  }

  Future<void> preloadClipAd() async {
    if (_interstitialAd != null || _interstitialLoading) return;
    _interstitialLoading = true;
    await RewardedInterstitialAd.load(
      adUnitId: _clipAdUnit,
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _interstitialLoading = false;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Clip ad load failed: $err');
          _interstitialLoading = false;
        },
      ),
    );
  }

  /// Shows short ad (~30s). Calls [onEarned] with points to credit.
  Future<void> showRewardedAd({required void Function(int points) onEarned}) async {
    if (_rewardedAd == null) {
      await preloadRewardedAd();
    }
    final ad = _rewardedAd;
    if (ad == null) return;
    _rewardedAd = null;
    await ad.show(onUserEarnedReward: (_, __) => onEarned(_rc.shortAdReward));
    unawaited(preloadRewardedAd()); // pre-load next
  }

  /// Shows video clip (~60s). Calls [onEarned] with points to credit.
  /// Returns [true] if the ad was shown, [false] if no ad was available.
  Future<bool> showClipAd({required void Function(int points) onEarned}) async {
    if (_interstitialAd == null) {
      await preloadClipAd();
    }
    final ad = _interstitialAd;
    if (ad == null) return false;
    _interstitialAd = null;
    await ad.show(onUserEarnedReward: (_, __) => onEarned(_rc.clipAdReward));
    unawaited(preloadClipAd()); // pre-load next
    return true;
  }

  void dispose() {
    _rewardedAd?.dispose();
    _interstitialAd?.dispose();
  }
}
