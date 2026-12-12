// lib/features/scan/widgets/scan_overlay.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Draws teal corner brackets and an animated horizontal scan line.
class ScanOverlay extends StatefulWidget {
  final double confidence; // 0.0–1.0, drives line opacity
  const ScanOverlay({super.key, required this.confidence});
  @override State<ScanOverlay> createState() => _ScanOverlayState();
}

class _ScanOverlayState extends State<ScanOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this, duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => CustomPaint(
      painter: _OverlayPainter(_ctrl.value, widget.confidence),
      child: const SizedBox.expand(),
    ),
  );
}

class _OverlayPainter extends CustomPainter {
  final double scanPosition; // 0.0–1.0 (y position of scan line)
  final double confidence;

  _OverlayPainter(this.scanPosition, this.confidence);

  @override
  void paint(Canvas canvas, Size size) {
    final bracketPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    const len = 24.0;
    const margin = 32.0;

    // Four corner brackets
    final corners = [
      const Offset(margin, margin),
      Offset(size.width - margin, margin),
      Offset(size.width - margin, size.height - margin),
      Offset(margin, size.height - margin),
    ];

    for (final c in corners) {
      final dx = c.dx < size.width / 2 ? len : -len;
      final dy = c.dy < size.height / 2 ? len : -len;
      canvas.drawLine(c, Offset(c.dx + dx, c.dy), bracketPaint);
      canvas.drawLine(c, Offset(c.dx, c.dy + dy), bracketPaint);
    }

    // Horizontal scan line
    if (confidence > 0.1) {
      final linePaint = Paint()
        ..color = AppColors.primary.withValues(alpha: confidence)
        ..strokeWidth = 1.5;
      final y = margin + (size.height - margin * 2) * scanPosition;
      canvas.drawLine(Offset(margin, y), Offset(size.width - margin, y), linePaint);
    }
  }

  @override bool shouldRepaint(_OverlayPainter old) =>
      old.scanPosition != scanPosition || old.confidence != confidence;
}
