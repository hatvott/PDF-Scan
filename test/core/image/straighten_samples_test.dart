import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:free_pdf_scanner/core/image/auto_straighten.dart';

img.Image _page(int lines) {
  final im = img.Image(width: 600, height: 800);
  img.fill(im, color: img.ColorRgb8(255, 255, 255));
  for (var i = 0; i < lines; i++) {
    final y = 80 + i * 28;
    img.fillRect(im,
        x1: 60, y1: y, x2: 540 - (i % 3) * 40, y2: y + 8,
        color: img.ColorRgb8(30, 30, 30));
  }
  return im;
}

void main() {
  test('10 synthetic samples: residual skew <= 2 deg, sideways detected', () {
    final angles = [-15.0, -10.0, -6.0, -3.0, -1.0, 1.0, 4.0, 7.0, 11.0, 15.0];
    final rows = <String>[];
    for (final a in angles) {
      final t = AutoStraighten.rotateOnWhite(_page(22), a);
      final fixed = AutoStraighten.straighten(t);
      final res = AutoStraighten.estimateSkew(fixed);
      rows.add('| $a | $res | ${res.abs() <= 2 ? "đạt" : "lỗi"} |');
      expect(res.abs(), lessThanOrEqualTo(2.0), reason: 'angle $a');
    }
    // ignore: avoid_print
    print(rows.join('\n'));
    final side = img.copyRotate(_page(22), angle: 90);
    expect(AutoStraighten.isSideways(side), isTrue);
  });
}
