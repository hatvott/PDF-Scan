// test/features/crop/crop_editor_test.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/features/crop/crop_editor.dart';

void main() {
  group('CropEditorController', () {
    test('initializes corners to full image bounds', () {
      const size = Size(400, 600);
      final ctrl = CropEditorController(imageSize: size);
      expect(ctrl.corners[0], const Offset(0, 0));       // TL
      expect(ctrl.corners[1], const Offset(400, 0));     // TR
      expect(ctrl.corners[2], const Offset(400, 600));   // BR
      expect(ctrl.corners[3], const Offset(0, 600));     // BL
    });

    test('moveCorner updates the correct corner', () {
      final ctrl = CropEditorController(imageSize: const Size(400, 600));
      ctrl.moveCorner(0, const Offset(20, 30));
      expect(ctrl.corners[0], const Offset(20, 30));
      expect(ctrl.corners[1], const Offset(400, 0)); // others unchanged
    });

    test('clampCorner keeps corner within image bounds', () {
      final ctrl = CropEditorController(imageSize: const Size(400, 600));
      ctrl.moveCorner(0, const Offset(-50, -50)); // out of bounds
      expect(ctrl.corners[0].dx, greaterThanOrEqualTo(0));
      expect(ctrl.corners[0].dy, greaterThanOrEqualTo(0));
    });
  });
}
