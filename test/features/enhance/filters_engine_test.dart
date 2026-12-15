import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:free_pdf_scanner/features/enhance/image_filters.dart';

/// Page with a left-to-right shadow gradient (paper 235 -> 120), black text
/// bars and a red stamp block.
img.Image _page() {
  final im = img.Image(width: 600, height: 800);
  for (var y = 0; y < 800; y++) {
    for (var x = 0; x < 600; x++) {
      final paper = (235 - 115 * x / 600).round();
      im.setPixelRgb(x, y, paper, paper, paper - 6);
    }
  }
  for (var k = 0; k < 8; k++) {
    final y0 = 100 + k * 60;
    for (var y = y0; y < y0 + 8; y++) {
      for (var x = 80; x < 500; x++) {
        final paper = (235 - 115 * x / 600).round();
        final v = (paper * 0.18).round();
        im.setPixelRgb(x, y, v, v, v);
      }
    }
  }
  for (var y = 650; y < 700; y++) {
    for (var x = 300; x < 360; x++) {
      im.setPixelRgb(x, y, 150, 30, 30);
    }
  }
  return im;
}

int _lum(img.Pixel p) => ((p.r * 77 + p.g * 151 + p.b * 28) / 256).round();

void main() {
  final src = _page();

  test('clean: shadow removed, paper white everywhere, text kept', () {
    final o = runFilter(src, 'clean');
    for (final x in [20, 300, 580]) {
      expect(_lum(o.getPixel(x, 20)), greaterThan(235),
          reason: 'paper at x=$x should be white');
    }
    expect(_lum(o.getPixel(200, 103)), lessThan(90), reason: 'text kept');
  });

  test('clean keeps the red stamp red', () {
    final o = runFilter(src, 'clean');
    final p = o.getPixel(330, 675);
    expect(p.r, greaterThan(p.g + 60));
  });

  test('magic keeps colour too', () {
    final p = runFilter(src, 'magic').getPixel(330, 675);
    expect(p.r, greaterThan(p.g + 60));
  });

  test('bw: only 0/255, shadow does not turn into black', () {
    final o = runFilter(src, 'bw');
    expect(o.getPixel(560, 20).r, 255, reason: 'dark shadow area stays white');
    expect(o.getPixel(200, 103).r, 0, reason: 'text black');
  });

  test('grayscale is neutral, sharp/bright keep size', () {
    final g = runFilter(src, 'grayscale').getPixel(330, 675);
    expect(g.r, g.g);
    expect(runFilter(src, 'sharp').width, 600);
    expect(runFilter(src, 'bright').height, 800);
  });

  test('speed: 1000px clean under 1.5s', () {
    final big = img.copyResize(src, width: 750, height: 1000);
    final sw = Stopwatch()..start();
    runFilter(big, 'clean');
    expect(sw.elapsedMilliseconds, lessThan(1500));
  });
}
