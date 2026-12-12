import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/image/upside_down.dart';

void main() {
  test('flip only when the flipped page reads clearly more text', () {
    expect(UpsideDown.shouldFlip(5, 400), isTrue);
    expect(UpsideDown.shouldFlip(380, 400), isFalse);
    expect(UpsideDown.shouldFlip(0, 10), isFalse);
  });
}
