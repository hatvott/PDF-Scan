import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:free_pdf_scanner/core/image/auto_straighten.dart';

img.Image _page() {
  final im = img.Image(width: 600, height: 800);
  img.fill(im, color: img.ColorRgb8(255, 255, 255));
  for (var y = 80; y < 740; y += 28) {
    img.fillRect(im,
        x1: 60, y1: y, x2: 540, y2: y + 8, color: img.ColorRgb8(0, 0, 0));
  }
  return im;
}

void main() {
  test('skew of 8 and -12 degrees is corrected within 2 degrees', () {
    for (final a in [8.0, -12.0, 3.0]) {
      final tilted = AutoStraighten.rotateOnWhite(_page(), a);
      final fixed = AutoStraighten.straighten(tilted);
      expect(AutoStraighten.estimateSkew(fixed).abs(), lessThanOrEqualTo(2.0),
          reason: 'angle $a');
    }
  });

  test('sideways page is detected, upright page is not', () {
    expect(AutoStraighten.isSideways(_page()), isFalse);
    expect(
        AutoStraighten.isSideways(img.copyRotate(_page(), angle: 90)), isTrue);
  });
}
