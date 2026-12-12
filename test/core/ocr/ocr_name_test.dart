import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/ocr/ocr_service.dart';

OcrPage page(List<String> lines) => OcrPage(
    width: 1000,
    height: 1400,
    lines: [for (final t in lines) OcrLine(t, const Rect.fromLTWH(0, 0, 10, 10))]);

void main() {
  final now = DateTime(2026, 12, 13);

  test('uses first readable line, keeps Vietnamese letters', () {
    expect(suggestFileName(page(['12', 'Hóa đơn tiền điện']), now),
        'Hóa_đơn_tiền_điện_2026-12-13');
  });

  test('strips characters not allowed in file names', () {
    expect(suggestFileName(page(['Invoice: A/B*C']), now),
        'Invoice_A_B_C_2026-12-13');
  });

  test('truncates long titles', () {
    final n = suggestFileName(page(['a' * 100]), now)!;
    expect(n.length, 40 + '_2026-12-13'.length);
  });

  test('returns null when nothing readable', () {
    expect(suggestFileName(page(['1', '--', '']), now), isNull);
    expect(suggestFileName(null, now), isNull);
  });
}
