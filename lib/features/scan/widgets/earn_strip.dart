// lib/features/scan/widgets/earn_strip.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/providers/core_providers.dart';

class EarnStrip extends ConsumerStatefulWidget {
  const EarnStrip({super.key});
  @override ConsumerState<EarnStrip> createState() => _EarnStripState();
}

class _EarnStripState extends ConsumerState<EarnStrip> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    final l10n = AppLocalizations.of(context);
    if (_dismissed || !rc.showEarnStripInCamera) return const SizedBox.shrink();
    return Container(
      height: 52,
      color: const Color(0xFFB7EDD8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final ads = ref.read(adsServiceProvider);
                final points = ref.read(pointsProvider.notifier);
                await ads.showRewardedAd(onEarned: (p) => points.addPoints(p));
              },
              child: Text(
                l10n.watchAdPoints(rc.shortAdReward),
                style: const TextStyle(color: Color(0xFF065F46), fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Color(0xFF065F46)),
            onPressed: () => setState(() => _dismissed = true),
          ),
        ],
      ),
    );
  }
}
