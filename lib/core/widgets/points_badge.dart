// lib/core/widgets/points_badge.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/core_providers.dart';

class PointsBadge extends ConsumerWidget {
  const PointsBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);
    final isLow = points < rc.lowThreshold;
    final isPro = ref.watch(isProProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isPro
          ? const Color(0xFF7C3AED)
          : (isLow ? const Color(0xFFF59E0B) : const Color(0xFF14B8A6)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        isPro ? '∞ Pro' : '$points đ',
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }
}
