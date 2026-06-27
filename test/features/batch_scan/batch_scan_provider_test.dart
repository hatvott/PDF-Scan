// test/features/batch_scan/batch_scan_provider_test.dart
import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/features/batch_scan/batch_scan_provider.dart';

void main() {
  group('BatchScanState', () {
    test('initial state has empty pages and no countdowns', () {
      const s = BatchScanState();
      expect(s.approvedPages, isEmpty);
      expect(s.pendingPagePath, isNull);
      expect(s.isCountingDownCapture, false);
      expect(s.isCountingDownApproval, false);
      expect(s.captureProgress, 0.0);
      expect(s.approvalProgress, 0.0);
    });

    test('copyWith updates only specified fields', () {
      const s = BatchScanState();
      final updated = s.copyWith(captureProgress: 0.5, isCountingDownCapture: true);
      expect(updated.captureProgress, 0.5);
      expect(updated.isCountingDownCapture, true);
      expect(updated.approvedPages, isEmpty); // unchanged
    });

    test('addApprovedPage adds path and clears pending', () {
      final s = const BatchScanState(pendingPagePath: '/tmp/page.jpg')
        .addApprovedPage('/tmp/page.jpg');
      expect(s.approvedPages, ['/tmp/page.jpg']);
      expect(s.pendingPagePath, isNull);
      expect(s.isCountingDownApproval, false);
    });
  });
}
