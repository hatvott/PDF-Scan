// lib/features/scan/document_detector.dart
import 'dart:io' show Platform;
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

import 'platform/ios_scanner_channel.dart';

class DocumentDetector {
  final DocumentScanner _scanner = DocumentScanner(
    options: DocumentScannerOptions(
      documentFormat: DocumentFormat.jpeg,
      mode: ScannerMode.full,
      pageLimit: 1,
      isGalleryImport: false,
    ),
  );

  /// Launches the native ML Kit document scanner for single-page high-quality scan.
  /// Returns list of captured image file paths, or [] if user cancelled.
  Future<List<String>> scanSinglePage() async {
    try {
      final result = await _scanner.scanDocument();
      return result.images;
    } catch (_) {
      return [];
    }
  }

  void close() => _scanner.close();

  /// Maximum pages per batch session.
  static const batchPageLimit = 50;

  /// Launches the native multi-page scanner (auto-crop and perspective
  /// correction are done by the scanner): ML Kit on Android, VisionKit on iOS.
  /// [pageLimit] caps the pages kept (remaining trial pages). Returns [] if
  /// the user cancels; other failures are rethrown so the UI can report them.
  static Future<List<String>> scanBatch({int pageLimit = batchPageLimit}) async {
    if (Platform.isIOS) {
      try {
        return await IosScannerChannel.startScan(maxPages: pageLimit);
      } on PlatformException catch (e) {
        if (isCancel(e) || e.code == 'user_cancelled') return [];
        rethrow;
      }
    }
    final scanner = DocumentScanner(
      options: DocumentScannerOptions(
        documentFormat: DocumentFormat.jpeg,
        mode: ScannerMode.full,
        pageLimit: pageLimit.clamp(1, batchPageLimit),
        isGalleryImport: false,
      ),
    );
    try {
      return (await scanner.scanDocument()).images;
    } on PlatformException catch (e) {
      if (isCancel(e)) return [];
      rethrow;
    } finally {
      await scanner.close();
    }
  }

  /// The plugin reports a user cancel as an error with this message.
  static bool isCancel(PlatformException e) =>
      (e.message ?? '').toLowerCase().contains('cancel');

  /// Converts 4 detected corner offsets to a confidence score 0.0–1.0.
  /// Larger, more rectangular quadrilateral = higher confidence.
  static double cornersToConfidence(List<Offset> corners) {
    if (corners.length != 4) return 0.0;

    // Compute area via shoelace formula
    double area = 0;
    for (int i = 0; i < 4; i++) {
      final j = (i + 1) % 4;
      area += corners[i].dx * corners[j].dy;
      area -= corners[j].dx * corners[i].dy;
    }
    area = area.abs() / 2;

    // Normalize: assume screen is ~134k pixels (320x420 typical view);
    // area covering most of the frame = near 1.0
    return (area / 134400).clamp(0.0, 1.0);
  }

  /// Sorts 4 corners into [TL, TR, BR, BL] order.
  static List<Offset> normalizeCorners(List<Offset> corners, Size imageSize) {
    if (corners.length != 4) return corners;
    final center = corners.fold(Offset.zero, (a, b) => a + b) / 4;
    final sorted = List<Offset>.from(corners);
    sorted.sort((a, b) {
      final angleA = atan2(a.dy - center.dy, a.dx - center.dx);
      final angleB = atan2(b.dy - center.dy, b.dx - center.dx);
      return angleA.compareTo(angleB);
    });
    // Rotate so TL (smallest x+y) is first
    int tlIndex = 0;
    double minSum = double.infinity;
    for (int i = 0; i < sorted.length; i++) {
      final sum = sorted[i].dx + sorted[i].dy;
      if (sum < minSum) { minSum = sum; tlIndex = i; }
    }
    return [
      sorted[tlIndex % 4],
      sorted[(tlIndex + 1) % 4],
      sorted[(tlIndex + 2) % 4],
      sorted[(tlIndex + 3) % 4],
    ];
  }
}
