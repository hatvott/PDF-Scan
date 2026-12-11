// lib/features/onboarding/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import 'widgets/onboarding_native_ad_card.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _page = 0;

  Future<void> _finish() async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool('first_launch', false);
    if (!mounted) return;
    context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final slides = [
      _SlideData(
        title: l10n.onboardingSlide1Title,
        body: l10n.onboardingSlide1Body,
        icon: Icons.document_scanner_rounded,
        dark: false,
        showNativeAd: true,
      ),
      _SlideData(
        title: l10n.onboardingSlide2Title,
        body: l10n.onboardingSlide2Body,
        icon: Icons.auto_fix_high_rounded,
        dark: false,
        showNativeAd: true,
      ),
      _SlideData(
        title: l10n.onboardingSlide3Title,
        body: l10n.onboardingSlide3Body,
        icon: Icons.verified_rounded,
        dark: true,
        showNativeAd: false,
      ),
    ];

    return Scaffold(
      body: Stack(children: [
        PageView.builder(
          controller: _pageCtrl,
          itemCount: slides.length,
          onPageChanged: (i) => setState(() => _page = i),
          itemBuilder: (_, i) => _SlidePage(
            data: slides[i],
          ),
        ),
        // Skip button
        if (_page < 2)
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 16,
            child: TextButton(
              onPressed: _finish,
              child: Text(l10n.skip, style: const TextStyle(color: Colors.grey)),
            ),
          ),
        // Dots + CTA
        Positioned(
          bottom: MediaQuery.of(context).padding.bottom + 24,
          left: 0, right: 0,
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) =>
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == _page ? 28 : 8, height: 8,
                decoration: BoxDecoration(
                  color: i == _page ? const Color(0xFF14B8A6) : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            )),
            if (_page == 2) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity, height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF14B8A6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                    ),
                    onPressed: _finish,
                    child: Text(l10n.getStarted, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ],
          ]),
        ),
      ]),
    );
  }
}

class _SlideData {
  final String title, body;
  final IconData icon;
  final bool dark;
  final bool showNativeAd;
  const _SlideData({
    required this.title,
    required this.body,
    required this.icon,
    required this.dark,
    required this.showNativeAd,
  });
}

class _SlidePage extends StatelessWidget {
  final _SlideData data;
  const _SlidePage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: data.dark ? const Color(0xFF0F1117) : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(data.icon, size: 80, color: const Color(0xFF14B8A6)),
        const SizedBox(height: 32),
        Text(data.title,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
            color: data.dark ? Colors.white : const Color(0xFF111827)),
          textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Text(data.body,
          style: TextStyle(fontSize: 16, color: data.dark ? Colors.white70 : const Color(0xFF6B7280)),
          textAlign: TextAlign.center),
        if (data.showNativeAd) ...[
          const SizedBox(height: 24),
          const OnboardingNativeAdCard(),
        ],
      ]),
    );
  }
}
