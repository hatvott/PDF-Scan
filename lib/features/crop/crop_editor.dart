// lib/features/crop/crop_editor.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Mutable controller for the 4-corner crop handle positions.
class CropEditorController extends ChangeNotifier {
  final Size imageSize;
  late List<Offset> corners;

  CropEditorController({required this.imageSize}) {
    corners = [
      Offset.zero,                                // TL
      Offset(imageSize.width, 0),                 // TR
      Offset(imageSize.width, imageSize.height),  // BR
      Offset(0, imageSize.height),                // BL
    ];
  }

  void moveCorner(int index, Offset position) {
    corners[index] = Offset(
      position.dx.clamp(0, imageSize.width),
      position.dy.clamp(0, imageSize.height),
    );
    notifyListeners();
  }
}

/// Draws semi-transparent overlay + 4 draggable corner handles.
class CropEditorOverlay extends StatelessWidget {
  final CropEditorController controller;
  final Size displaySize; // widget render size (may differ from imageSize)
  final double rotation;

  const CropEditorOverlay({
    super.key,
    required this.controller,
    required this.displaySize,
    this.rotation = 0,
  });

  // Scale factor from image coords → display coords
  Offset _toDisplay(Offset imageOffset) {
    final sx = displaySize.width / controller.imageSize.width;
    final sy = displaySize.height / controller.imageSize.height;
    return Offset(imageOffset.dx * sx, imageOffset.dy * sy);
  }

  Offset _toImage(Offset displayOffset) {
    final sx = controller.imageSize.width / displaySize.width;
    final sy = controller.imageSize.height / displaySize.height;
    return Offset(displayOffset.dx * sx, displayOffset.dy * sy);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) => Stack(children: [
        // Overlay quad
        CustomPaint(
          size: displaySize,
          painter: _QuadPainter(controller.corners.map(_toDisplay).toList()),
        ),
        // Drag handles
        ...List.generate(4, (i) {
          final displayPos = _toDisplay(controller.corners[i]);
          return Positioned(
            left: displayPos.dx - 16,
            top: displayPos.dy - 16,
            child: GestureDetector(
              onPanUpdate: (d) {
                final currentDisplay = _toDisplay(controller.corners[i]);
                final newDisplay = currentDisplay + d.delta;
                controller.moveCorner(i, _toImage(newDisplay));
              },
              child: Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle,
                ),
              ),
            ),
          );
        }),
      ]),
    );
  }
}

class _QuadPainter extends CustomPainter {
  final List<Offset> corners; // in display coords
  _QuadPainter(this.corners);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(corners[0].dx, corners[0].dy)
      ..lineTo(corners[1].dx, corners[1].dy)
      ..lineTo(corners[2].dx, corners[2].dy)
      ..lineTo(corners[3].dx, corners[3].dy)
      ..close();

    // Dark outside overlay
    final outside = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addPath(path, Offset.zero)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(outside, Paint()..color = Colors.black54);

    // Teal border
    canvas.drawPath(path, Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2);
  }

  @override bool shouldRepaint(_QuadPainter old) => old.corners != corners;
}
