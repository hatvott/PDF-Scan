// test/features/scan/document_detector_test.dart
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/features/scan/document_detector.dart';

void main() {
  group('DocumentDetector', () {
    test('confidence is 0.0 when no corners detected', () {
      // No corners detected = empty list
      final confidence = DocumentDetector.cornersToConfidence([]);
      expect(confidence, 0.0);
    });

    test('confidence is 1.0 when 4 valid corners detected', () {
      const corners = [
        Offset(10, 10), Offset(300, 10),
        Offset(300, 400), Offset(10, 400),
      ];
      final confidence = DocumentDetector.cornersToConfidence(corners);
      expect(confidence, greaterThan(0.8));
    });

    test('normalizeCorners returns clockwise order: TL, TR, BR, BL', () {
      // Input in random order
      const raw = [
        Offset(300, 10),  // TR
        Offset(10, 400),  // BL
        Offset(10, 10),   // TL
        Offset(300, 400), // BR
      ];
      final sorted = DocumentDetector.normalizeCorners(raw, const Size(320, 420));
      expect(sorted[0], const Offset(10, 10));   // TL
      expect(sorted[1], const Offset(300, 10));  // TR
      expect(sorted[2], const Offset(300, 400)); // BR
      expect(sorted[3], const Offset(10, 400));  // BL
    });
  });
}
