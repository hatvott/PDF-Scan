// test/features/enhance/clean_filter_test.dart
//
// R12P2-04: the Clean filter's background whitening must NOT erase faint marks
// (pencil, light signatures) — PRD requires enhancement to preserve stamps,
// signatures, handwriting and colored marks. These tests pin the whitening
// curve so a future tweak can't silently reintroduce the old hard >185 cliff.

import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/features/enhance/image_filters.dart';

void main() {
  group('cleanWhiten (Clean filter background whitening)', () {
    test('preserves faint marks at/below the knee (not snapped to white)', () {
      // Values that the old rule (>185 -> 255) would have erased.
      for (final v in [150, 170, 185, 190, 200, kCleanKnee]) {
        expect(cleanWhiten(v), v,
            reason: 'luminance $v is a faint mark and must be left unchanged');
      }
    });

    test('snaps genuine near-white background to pure white', () {
      for (final v in [kCleanWhite, 248, 255]) {
        expect(cleanWhiten(v), 255,
            reason: 'luminance $v is background and should become pure white');
      }
    });

    test('shoulder band eases up gently without a hard cliff', () {
      // Between knee and white: brightened but never fully erased, and
      // monotonic (no discontinuity).
      var prev = kCleanKnee;
      for (int v = kCleanKnee + 1; v < kCleanWhite; v++) {
        final out = cleanWhiten(v);
        expect(out, greaterThanOrEqualTo(v),
            reason: 'shoulder should only brighten, never darken');
        expect(out, lessThan(255),
            reason: 'shoulder value $v must not be fully whitened');
        expect(out, greaterThanOrEqualTo(prev),
            reason: 'curve must be monotonic non-decreasing');
        prev = out;
      }
    });

    test('dark text/ink is untouched', () {
      for (final v in [0, 20, 60, 128]) {
        expect(cleanWhiten(v), v);
      }
    });

    test('knee sits above the old cliff so previously-erased marks survive', () {
      // Regression guard: the old code erased anything > 185. The knee must stay
      // comfortably above 185 so light-gray marks are preserved.
      expect(kCleanKnee, greaterThan(185));
    });
  });
}
