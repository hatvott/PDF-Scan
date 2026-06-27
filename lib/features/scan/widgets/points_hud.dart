// lib/features/scan/widgets/points_hud.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/core_providers.dart';

class PointsHud extends ConsumerWidget {
  final int pageCost;
  const PointsHud({super.key, this.pageCost = 1});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);
    final isLow = points < rc.lowThreshold;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isLow ? const Color(0xFFF59E0B) : const Color(0xFF14B8A6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        // ignore: unnecessary_brace_in_string_interps
        '$points điểm · −${pageCost}đ/trang',
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
