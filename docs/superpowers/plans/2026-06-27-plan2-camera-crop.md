# Camera + Crop Rebuild Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace system-sheet camera with a fully-custom Flutter camera viewfinder, add real-time ML Kit document detection, and rebuild CropScreen with 4-corner perspective warp using `image.copyRectify()`.

**Architecture:** `CameraScreen` owns a `CameraController` and streams frames to `DocumentDetector` (ML Kit). Detected corners flow back to UI as a confidence value (0.0–1.0) that drives the overlay animation. On capture, raw image + detected corners are passed to `CropScreen`, which renders a `CustomPainter` overlay with draggable corner handles. On confirm, `image.copyRectify()` applies perspective correction then `image.copyRotate()` applies any rotation — all pure Dart, no native dependencies.

**Tech Stack:** `camera` ^0.11.0, `google_mlkit_document_scanner` ^0.1.0, `image` ^4.1.0, Riverpod, go_router

**Depends on:** Plan 1 (core providers must exist)

---

## File Map

### New files
- `lib/features/scan/camera_screen.dart` — full-screen camera viewfinder, points HUD, earn strip
- `lib/features/scan/camera_provider.dart` + `.g.dart` — CameraNotifier (controller lifecycle)
- `lib/features/scan/document_detector.dart` — ML Kit wrapper, returns List<Offset> corners + confidence
- `lib/features/scan/widgets/scan_overlay.dart` — corner brackets + animated scan line
- `lib/features/scan/widgets/points_hud.dart` — points pill HUD (teal → amber)
- `lib/features/scan/widgets/earn_strip.dart` — dismissible 52px earn nudge strip
- `lib/features/crop/crop_screen.dart` — FULL REWRITE
- `lib/features/crop/crop_editor.dart` — CustomPainter + corner drag + copyRectify
- `lib/features/crop/crop_provider.dart` — FULL REWRITE, holds corners + rotation

### Modified files
- `lib/core/router/app_router.dart` — update /scan and /crop route params

### Test files
- `test/features/crop/crop_editor_test.dart`
- `test/features/scan/document_detector_test.dart`

---

## Task 1: DocumentDetector (ML Kit Wrapper)

**Files:**
- Create: `lib/features/scan/document_detector.dart`
- Create: `test/features/scan/document_detector_test.dart`

- [ ] **Step 1: Write failing test**

```dart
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
      final sorted = DocumentDetector.normalizeCorners(raw, Size(320, 420));
      expect(sorted[0], const Offset(10, 10));   // TL
      expect(sorted[1], const Offset(300, 10));  // TR
      expect(sorted[2], const Offset(300, 400)); // BR
      expect(sorted[3], const Offset(10, 400));  // BL
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/features/scan/document_detector_test.dart
```

Expected: FAIL — `DocumentDetector` not found.

- [ ] **Step 3: Implement DocumentDetector**

```dart
// lib/features/scan/document_detector.dart
import 'dart:math';
import 'package:flutter/widgets.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';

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
      final result = await _scanner.startDocumentScanning();
      return result.images.map((i) => i.path).toList();
    } catch (_) {
      return [];
    }
  }

  void close() => _scanner.close();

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

    // Normalize: assume screen is ~300k pixels; area 200k+ = near full frame = 1.0
    return (area / 200000).clamp(0.0, 1.0);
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
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/features/scan/document_detector_test.dart
```

Expected: PASS (3 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/features/scan/document_detector.dart test/features/scan/document_detector_test.dart
git commit -m "feat(scan): add DocumentDetector — ML Kit wrapper + cornersToConfidence + normalizeCorners"
```

---

## Task 2: Scan Overlay Widgets

**Files:**
- Create: `lib/features/scan/widgets/scan_overlay.dart`
- Create: `lib/features/scan/widgets/points_hud.dart`
- Create: `lib/features/scan/widgets/earn_strip.dart`

- [ ] **Step 1: Create scan_overlay.dart**

```dart
// lib/features/scan/widgets/scan_overlay.dart
import 'package:flutter/material.dart';

/// Draws teal corner brackets and an animated horizontal scan line.
class ScanOverlay extends StatefulWidget {
  final double confidence; // 0.0–1.0, drives line opacity
  const ScanOverlay({super.key, required this.confidence});
  @override State<ScanOverlay> createState() => _ScanOverlayState();
}

class _ScanOverlayState extends State<ScanOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this, duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => CustomPaint(
      painter: _OverlayPainter(_ctrl.value, widget.confidence),
      child: const SizedBox.expand(),
    ),
  );
}

class _OverlayPainter extends CustomPainter {
  final double scanPosition; // 0.0–1.0 (y position of scan line)
  final double confidence;

  _OverlayPainter(this.scanPosition, this.confidence);

  @override
  void paint(Canvas canvas, Size size) {
    final bracketPaint = Paint()
      ..color = const Color(0xFF14B8A6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    const len = 24.0;
    const margin = 32.0;

    // Four corner brackets
    final corners = [
      Offset(margin, margin),
      Offset(size.width - margin, margin),
      Offset(size.width - margin, size.height - margin),
      Offset(margin, size.height - margin),
    ];

    for (final c in corners) {
      final dx = c.dx < size.width / 2 ? len : -len;
      final dy = c.dy < size.height / 2 ? len : -len;
      canvas.drawLine(c, Offset(c.dx + dx, c.dy), bracketPaint);
      canvas.drawLine(c, Offset(c.dx, c.dy + dy), bracketPaint);
    }

    // Horizontal scan line
    if (confidence > 0.1) {
      final linePaint = Paint()
        ..color = const Color(0xFF14B8A6).withOpacity(confidence)
        ..strokeWidth = 1.5;
      final y = margin + (size.height - margin * 2) * scanPosition;
      canvas.drawLine(Offset(margin, y), Offset(size.width - margin, y), linePaint);
    }
  }

  @override bool shouldRepaint(_OverlayPainter old) =>
      old.scanPosition != scanPosition || old.confidence != confidence;
}
```

- [ ] **Step 2: Create points_hud.dart**

```dart
// lib/features/scan/widgets/points_hud.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/core_providers.dart';

class PointsHud extends ConsumerWidget {
  final int pageCost;
  const PointsHud({super.key, this.pageCost = 1});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);
    final isLow = points < rc.lowThreshold;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isLow ? const Color(0xFFF59E0B) : const Color(0xFF14B8A6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$points điểm · −${pageCost}đ/trang',
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
```

- [ ] **Step 3: Create earn_strip.dart**

```dart
// lib/features/scan/widgets/earn_strip.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/core_providers.dart';

class EarnStrip extends ConsumerStatefulWidget {
  const EarnStrip({super.key});
  @override ConsumerState<EarnStrip> createState() => _EarnStripState();
}

class _EarnStripState extends ConsumerState<EarnStrip> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    if (_dismissed || !rc.showEarnStripInCamera) return const SizedBox.shrink();
    return Container(
      height: 52,
      color: const Color(0xFFB7EDD8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final ads = ref.read(adsServiceProvider);
                final points = ref.read(pointsProvider.notifier);
                await ads.showRewardedAd(onEarned: (p) => points.addPoints(p));
              },
              child: const Text(
                'Xem quảng cáo · Nhận +5đ',
                style: TextStyle(color: Color(0xFF065F46), fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Color(0xFF065F46)),
            onPressed: () => setState(() => _dismissed = true),
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 4: Commit**

```bash
git add lib/features/scan/widgets/
git commit -m "feat(scan): add ScanOverlay, PointsHud, EarnStrip widgets"
```

---

## Task 3: CameraScreen + CameraProvider

**Files:**
- Create: `lib/features/scan/camera_provider.dart`
- Create: `lib/features/scan/camera_screen.dart`

- [ ] **Step 1: Create CameraProvider**

```dart
// lib/features/scan/camera_provider.dart
import 'package:camera/camera.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'document_detector.dart';

part 'camera_provider.g.dart';

enum CaptureStatus { idle, detecting, capturing, done, error }

class CameraState {
  final CaptureStatus status;
  final double confidence;
  final List<String> capturedPaths;
  const CameraState({
    this.status = CaptureStatus.idle,
    this.confidence = 0.0,
    this.capturedPaths = const [],
  });
  CameraState copyWith({CaptureStatus? status, double? confidence, List<String>? capturedPaths}) =>
      CameraState(
        status: status ?? this.status,
        confidence: confidence ?? this.confidence,
        capturedPaths: capturedPaths ?? this.capturedPaths,
      );
}

@riverpod
class CameraSession extends _$CameraSession {
  CameraController? _ctrl;
  final _detector = DocumentDetector();

  @override CameraState build() => const CameraState();

  Future<CameraController> initCamera() async {
    final cameras = await availableCameras();
    _ctrl = CameraController(cameras.first, ResolutionPreset.high, enableAudio: false);
    await _ctrl!.initialize();
    return _ctrl!;
  }

  void updateConfidence(double value) {
    state = state.copyWith(confidence: value, status: CaptureStatus.detecting);
  }

  /// For single-page scan: launches ML Kit native scanner for best quality.
  Future<List<String>> scanSinglePage() async {
    state = state.copyWith(status: CaptureStatus.capturing);
    final paths = await _detector.scanSinglePage();
    if (paths.isEmpty) {
      state = state.copyWith(status: CaptureStatus.idle);
      return [];
    }
    state = state.copyWith(status: CaptureStatus.done, capturedPaths: paths);
    return paths;
  }

  /// For batch scan: takes a raw photo via CameraController.
  Future<String?> captureFrame() async {
    if (_ctrl == null || !_ctrl!.value.isInitialized) return null;
    try {
      final xFile = await _ctrl!.takePicture();
      return xFile.path;
    } catch (_) {
      return null;
    }
  }

  void reset() {
    state = const CameraState();
    _detector.close();
  }

  @override void dispose() { _ctrl?.dispose(); super.dispose(); }
}
```

- [ ] **Step 2: Run code gen**

```bash
dart run build_runner build --delete-conflicting-outputs
```

Expected: generates `camera_provider.g.dart`.

- [ ] **Step 3: Create CameraScreen**

```dart
// lib/features/scan/camera_screen.dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import 'camera_provider.dart';
import 'widgets/earn_strip.dart';
import 'widgets/points_hud.dart';
import 'widgets/scan_overlay.dart';

class CameraScreen extends ConsumerStatefulWidget {
  const CameraScreen({super.key});
  @override ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> {
  CameraController? _ctrl;
  bool _cameraReady = false;
  bool _isCapturing = false;
  bool _flashOn = false;
  bool _gridOn = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _ctrl = await ref.read(cameraSessionProvider.notifier).initCamera();
    if (mounted) setState(() => _cameraReady = true);
  }

  Future<void> _onShutter() async {
    if (_isCapturing) return;
    // Check points gate
    final canScan = ref.read(canScanProvider(1));
    if (!canScan) { context.push(Routes.earnPoints); return; }

    setState(() => _isCapturing = true);
    final paths = await ref.read(cameraSessionProvider.notifier).scanSinglePage();
    if (!mounted) return;
    setState(() => _isCapturing = false);
    if (paths.isNotEmpty) context.push(Routes.crop, extra: paths);
  }

  @override
  Widget build(BuildContext context) {
    final camState = ref.watch(cameraSessionProvider);
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(children: [
        // Viewfinder
        if (_cameraReady && _ctrl != null)
          Positioned.fill(child: CameraPreview(_ctrl!)),

        // Scan overlay
        if (_cameraReady)
          Positioned.fill(child: ScanOverlay(confidence: camState.confidence)),

        // Top bar
        Positioned(
          top: 0, left: 0, right: 0,
          child: SafeArea(child: _TopBar(
            flashOn: _flashOn,
            gridOn: _gridOn,
            onClose: () => context.pop(),
            onToggleFlash: () => setState(() => _flashOn = !_flashOn),
            onToggleGrid: () => setState(() => _gridOn = !_gridOn),
          )),
        ),

        // Points HUD top-right
        Positioned(top: MediaQuery.of(context).padding.top + 52, right: 16,
          child: const PointsHud(pageCost: 1)),

        // Bottom area
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // Earn strip (shown when camera is idle)
            if (camState.status != CaptureStatus.capturing) const EarnStrip(),
            // Bottom toolbar
            _BottomToolbar(
              isCapturing: _isCapturing,
              onShutter: _onShutter,
              onFlipCamera: () {},
            ),
          ]),
        ),
      ]),
    );
  }
}

class _TopBar extends StatelessWidget {
  final bool flashOn, gridOn;
  final VoidCallback onClose, onToggleFlash, onToggleGrid;
  const _TopBar({required this.flashOn, required this.gridOn,
    required this.onClose, required this.onToggleFlash, required this.onToggleGrid});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: onClose),
      const Spacer(),
      IconButton(
        icon: Icon(flashOn ? Icons.flash_on : Icons.flash_off, color: Colors.white),
        onPressed: onToggleFlash,
      ),
      IconButton(
        icon: Icon(gridOn ? Icons.grid_on : Icons.grid_off, color: Colors.white),
        onPressed: onToggleGrid,
      ),
    ],
  );
}

class _BottomToolbar extends StatelessWidget {
  final bool isCapturing;
  final VoidCallback onShutter, onFlipCamera;
  const _BottomToolbar({required this.isCapturing, required this.onShutter, required this.onFlipCamera});

  @override
  Widget build(BuildContext context) => Container(
    color: const Color(0xFF1C2128),
    padding: EdgeInsets.only(
      top: 16, bottom: MediaQuery.of(context).padding.bottom + 16, left: 32, right: 32),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      const SizedBox(width: 48),
      GestureDetector(
        onTap: onShutter,
        child: Container(
          width: 64, height: 64,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: isCapturing
            ? const Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator(strokeWidth: 2))
            : const SizedBox.shrink(),
        ),
      ),
      IconButton(
        icon: const Icon(Icons.flip_camera_android, color: Colors.white, size: 28),
        onPressed: onFlipCamera,
      ),
    ]),
  );
}
```

- [ ] **Step 4: Commit**

```bash
git add lib/features/scan/
dart run build_runner build --delete-conflicting-outputs
git add lib/features/scan/camera_provider.g.dart
git commit -m "feat(camera): add custom CameraScreen with viewfinder, points HUD, earn strip, ML Kit scan"
```

---

## Task 4: CropEditor Widget (CustomPainter + Corner Drag)

**Files:**
- Create: `lib/features/crop/crop_editor.dart`
- Create: `test/features/crop/crop_editor_test.dart`

- [ ] **Step 1: Write failing test**

```dart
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
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/features/crop/crop_editor_test.dart
```

Expected: FAIL.

- [ ] **Step 3: Implement CropEditor**

```dart
// lib/features/crop/crop_editor.dart
import 'package:flutter/material.dart';

/// Mutable controller for the 4-corner crop handle positions.
class CropEditorController extends ChangeNotifier {
  final Size imageSize;
  late List<Offset> corners;

  CropEditorController({required this.imageSize}) {
    corners = [
      Offset.zero,                                // TL
      Offset(imageSize.width, 0),                 // TR
      Offset(imageSize.width, imageSize.height),  // BR
      Offset(0, imageSize.height),                // BL
    ];
  }

  void moveCorner(int index, Offset position) {
    corners[index] = Offset(
      position.dx.clamp(0, imageSize.width),
      position.dy.clamp(0, imageSize.height),
    );
    notifyListeners();
  }
}

/// Draws semi-transparent overlay + 4 draggable corner handles.
class CropEditorOverlay extends StatelessWidget {
  final CropEditorController controller;
  final Size displaySize; // widget render size (may differ from imageSize)
  final double rotation;

  const CropEditorOverlay({
    super.key,
    required this.controller,
    required this.displaySize,
    this.rotation = 0,
  });

  // Scale factor from image coords → display coords
  Offset _toDisplay(Offset imageOffset) {
    final sx = displaySize.width / controller.imageSize.width;
    final sy = displaySize.height / controller.imageSize.height;
    return Offset(imageOffset.dx * sx, imageOffset.dy * sy);
  }

  Offset _toImage(Offset displayOffset) {
    final sx = controller.imageSize.width / displaySize.width;
    final sy = controller.imageSize.height / displaySize.height;
    return Offset(displayOffset.dx * sx, displayOffset.dy * sy);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, __) => Stack(children: [
        // Overlay quad
        CustomPaint(
          size: displaySize,
          painter: _QuadPainter(controller.corners.map(_toDisplay).toList()),
        ),
        // Drag handles
        ...List.generate(4, (i) {
          final displayPos = _toDisplay(controller.corners[i]);
          return Positioned(
            left: displayPos.dx - 16,
            top: displayPos.dy - 16,
            child: GestureDetector(
              onPanUpdate: (d) {
                final newDisplay = displayPos + d.delta;
                controller.moveCorner(i, _toImage(newDisplay));
              },
              child: Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFF14B8A6), shape: BoxShape.circle,
                ),
              ),
            ),
          );
        }),
      ]),
    );
  }
}

class _QuadPainter extends CustomPainter {
  final List<Offset> corners; // in display coords
  _QuadPainter(this.corners);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(corners[0].dx, corners[0].dy)
      ..lineTo(corners[1].dx, corners[1].dy)
      ..lineTo(corners[2].dx, corners[2].dy)
      ..lineTo(corners[3].dx, corners[3].dy)
      ..close();

    // Dark outside overlay
    final outside = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addPath(path, Offset.zero)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(outside, Paint()..color = Colors.black54);

    // Teal border
    canvas.drawPath(path, Paint()
      ..color = const Color(0xFF14B8A6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2);
  }

  @override bool shouldRepaint(_QuadPainter old) => old.corners != corners;
}
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/features/crop/crop_editor_test.dart
```

Expected: PASS (3 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/features/crop/crop_editor.dart test/features/crop/crop_editor_test.dart
git commit -m "feat(crop): add CropEditorController + CropEditorOverlay with 4-corner drag handles"
```

---

## Task 5: CropProvider (Perspective Warp + Rotation)

**Files:**
- Create: `lib/features/crop/crop_provider.dart` (full rewrite)

- [ ] **Step 1: Rewrite CropProvider**

```dart
// lib/features/crop/crop_provider.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:image/image.dart' as img;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path_provider/path_provider.dart';

part 'crop_provider.g.dart';

class CropSessionState {
  final List<String> imagePaths;
  final int currentIndex;
  final double rotation; // degrees
  final bool isProcessing;

  const CropSessionState({
    this.imagePaths = const [],
    this.currentIndex = 0,
    this.rotation = 0,
    this.isProcessing = false,
  });

  CropSessionState copyWith({
    List<String>? imagePaths,
    int? currentIndex,
    double? rotation,
    bool? isProcessing,
  }) => CropSessionState(
    imagePaths: imagePaths ?? this.imagePaths,
    currentIndex: currentIndex ?? this.currentIndex,
    rotation: rotation ?? this.rotation,
    isProcessing: isProcessing ?? this.isProcessing,
  );
}

@riverpod
class CropSession extends _$CropSession {
  @override CropSessionState build() => const CropSessionState();

  void init(List<String> paths) => state = state.copyWith(imagePaths: paths);

  void setRotation(double degrees) => state = state.copyWith(rotation: degrees);

  void removePage(int index) {
    final updated = List<String>.from(state.imagePaths)..removeAt(index);
    state = state.copyWith(
      imagePaths: updated,
      currentIndex: state.currentIndex.clamp(0, updated.length - 1),
    );
  }

  /// Applies perspective warp (4 corners) + rotation to image at [index].
  /// Saves result as new JPEG and replaces the path in state.
  Future<void> applyCrop({
    required int index,
    required List<Offset> corners, // [TL, TR, BR, BL] in image coordinates
    required double rotation,
    required Size imageSize,
  }) async {
    state = state.copyWith(isProcessing: true);

    final inputBytes = await File(state.imagePaths[index]).readAsBytes();
    img.Image? image = img.decodeImage(inputBytes);
    if (image == null) { state = state.copyWith(isProcessing: false); return; }

    // 1. Perspective warp via copyRectify
    image = img.copyRectify(
      image,
      topLeft: img.Point(corners[0].dx.toInt(), corners[0].dy.toInt()),
      topRight: img.Point(corners[1].dx.toInt(), corners[1].dy.toInt()),
      bottomRight: img.Point(corners[2].dx.toInt(), corners[2].dy.toInt()),
      bottomLeft: img.Point(corners[3].dx.toInt(), corners[3].dy.toInt()),
    );

    // 2. Rotation
    if (rotation != 0) {
      image = img.copyRotate(image, angle: rotation);
    }

    // 3. Save output
    final dir = await getApplicationDocumentsDirectory();
    final outPath = '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(outPath).writeAsBytes(img.encodeJpg(image, quality: 92));

    final updated = List<String>.from(state.imagePaths)..[index] = outPath;
    state = state.copyWith(imagePaths: updated, isProcessing: false);
  }
}
```

- [ ] **Step 2: Run code gen**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/crop/crop_provider.dart lib/features/crop/crop_provider.g.dart
git commit -m "feat(crop): rewrite CropProvider — perspective warp via image.copyRectify + rotation"
```

---

## Task 6: CropScreen (Full Rewrite)

**Files:**
- Create: `lib/features/crop/crop_screen.dart` (full rewrite)

- [ ] **Step 1: Rewrite CropScreen**

```dart
// lib/features/crop/crop_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import 'crop_editor.dart';
import 'crop_provider.dart';

class CropScreen extends ConsumerStatefulWidget {
  const CropScreen({super.key, required this.imagePaths});
  final List<String> imagePaths;
  @override ConsumerState<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends ConsumerState<CropScreen> {
  late CropEditorController _editorCtrl;
  double _rotation = 0;
  Size _imageSize = Size.zero;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cropSessionProvider.notifier).init(widget.imagePaths);
      _loadImageSize(widget.imagePaths.first);
    });
  }

  void _loadImageSize(String path) {
    final image = Image.file(File(path));
    image.image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener((info, _) {
        if (!mounted) return;
        final size = Size(
          info.image.width.toDouble(), info.image.height.toDouble());
        setState(() {
          _imageSize = size;
          _editorCtrl = CropEditorController(imageSize: size);
        });
      }),
    );
  }

  Future<void> _confirm() async {
    if (_imageSize == Size.zero) return;
    await ref.read(cropSessionProvider.notifier).applyCrop(
      index: _currentIndex,
      corners: _editorCtrl.corners,
      rotation: _rotation,
      imageSize: _imageSize,
    );
    if (!mounted) return;
    final paths = ref.read(cropSessionProvider).imagePaths;
    context.push(Routes.enhance, extra: paths);
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(cropSessionProvider);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Chỉnh ảnh', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: session.isProcessing ? null : _confirm,
            child: const Text('Xong', style: TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: _imageSize == Size.zero
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(builder: (_, constraints) {
              final displaySize = Size(constraints.maxWidth, constraints.maxHeight);
              return Stack(children: [
                Image.file(File(widget.imagePaths[_currentIndex]),
                  width: displaySize.width, height: displaySize.height, fit: BoxFit.contain),
                CropEditorOverlay(
                  controller: _editorCtrl,
                  displaySize: displaySize,
                  rotation: _rotation,
                ),
              ]);
            }),
        ),
        // Rotation slider
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Row(children: [
            const Icon(Icons.rotate_left, color: Colors.white54),
            Expanded(
              child: Slider(
                value: _rotation,
                min: -45, max: 45,
                activeColor: const Color(0xFF14B8A6),
                onChanged: (v) {
                  setState(() => _rotation = v);
                  ref.read(cropSessionProvider.notifier).setRotation(v);
                },
              ),
            ),
            const Icon(Icons.rotate_right, color: Colors.white54),
          ]),
        ),
        if (session.isProcessing)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: CircularProgressIndicator(color: Color(0xFF14B8A6)),
          ),
      ]),
    );
  }
}
```

- [ ] **Step 2: Update Routes in app_router.dart**

In `lib/core/router/app_router.dart`, ensure `/crop` route passes `List<String>` as extra:

```dart
GoRoute(
  path: '/crop',
  name: 'crop',
  builder: (context, state) => CropScreen(
    imagePaths: state.extra as List<String>,
  ),
),
```

- [ ] **Step 3: Flutter analyze**

```bash
flutter analyze lib/features/scan/ lib/features/crop/
```

Expected: no errors.

- [ ] **Step 4: Commit**

```bash
git add lib/features/crop/crop_screen.dart lib/core/router/app_router.dart
git commit -m "feat(crop): full rewrite CropScreen — corner handles, rotation slider, perspective warp"
```

---

## Task 7: Run Tests + Build + Deploy

- [ ] **Step 1: Run all tests**

```bash
flutter test test/features/scan/ test/features/crop/
```

Expected: PASS.

- [ ] **Step 2: Build debug APK**

```bash
flutter build apk --debug
```

Expected: BUILD SUCCESSFUL.

- [ ] **Step 3: Deploy to Pixel 6a**

```bash
flutter install -d 24131JEGR10605
```

- [ ] **Step 4: Manual smoke test**
- Open app → tap "Scan đơn"
- Camera screen shows with viewfinder ✓
- Points HUD visible top-right ✓
- Earn strip visible above toolbar ✓
- Tap shutter → ML Kit scanner opens, scan a document
- Returns to crop screen with detected corners ✓
- Drag corners to adjust ✓
- Tap "Xong" → proceeds to enhance screen ✓

- [ ] **Step 5: Push**

```bash
git push origin main
```
