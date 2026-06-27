// lib/features/batch_scan/widgets/capture_ring.dart
import 'package:flutter/material.dart';

/// Animated ring around the shutter button showing capture countdown progress.
class CaptureRing extends StatelessWidget {
  final double progress; // 0.0–1.0
  final double size;

  const CaptureRing({super.key, required this.progress, this.size = 80});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: Stack(alignment: Alignment.center, children: [
      CircularProgressIndicator(
        value: progress,
        strokeWidth: 4,
        backgroundColor: Colors.white24,
        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF14B8A6)),
      ),
      Container(
        width: size - 12, height: size - 12,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    ]),
  );
}
