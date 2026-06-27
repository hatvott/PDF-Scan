// lib/features/onboarding/widgets/onboarding_native_ad_card.dart
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class OnboardingNativeAdCard extends StatefulWidget {
  const OnboardingNativeAdCard({super.key});
  @override State<OnboardingNativeAdCard> createState() => _OnboardingNativeAdCardState();
}

class _OnboardingNativeAdCardState extends State<OnboardingNativeAdCard> {
  NativeAd? _ad;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  void _loadAd() {
    _ad = NativeAd(
      adUnitId: 'ca-app-pub-3940256099942544/2247696110', // test ID
      listener: NativeAdListener(
        onAdLoaded: (_) => setState(() => _loaded = true),
        onAdFailedToLoad: (_, __) {},
      ),
      request: const AdRequest(),
      nativeTemplateStyle: NativeTemplateStyle(templateType: TemplateType.small),
    )..load();
  }

  @override void dispose() { _ad?.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    if (!_loaded || _ad == null) {
      // Placeholder shown while ad loads
      return Container(
        height: 60,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(children: [
          SizedBox(width: 12),
          Icon(Icons.ad_units_outlined, size: 20, color: Color(0xFF9CA3AF)),
          SizedBox(width: 8),
          Expanded(child: Text('Đang tải quảng cáo...', style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)))),
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Text('Được tài trợ', style: TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
          ),
        ]),
      );
    }
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: AdWidget(ad: _ad!),
    );
  }
}
