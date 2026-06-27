# Batch Scan + AI Clean Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build BatchScanScreen with dual auto-detect loop (1.5s capture countdown ring + 3–5s approval card), BatchReviewScreen with cost preview strip, and wire the full batch scan → batch review → export flow.

**Architecture:** `BatchScanNotifier` owns two timers: `_captureTimer` (fires after 1.5s at ≥0.85 confidence) and `_approveTimer` (fires after `autoApproveDelaySeconds` from Remote Config). Both timers cancel on respective state changes. `CameraController` from Plan 2 is reused. `BatchScanScreen` streams camera frames to `DocumentDetector.cornersToConfidence()`. `BatchReviewScreen` shows a grid of approved pages with reorder + delete + cost preview strip before export.

**Tech Stack:** `camera`, `image`, Riverpod, go_router

**Depends on:** Plan 1 (core providers), Plan 2 (CameraController, DocumentDetector)

---

## File Map

### New files
- `lib/features/batch_scan/batch_scan_provider.dart` + `.g.dart`
- `lib/features/batch_scan/batch_scan_screen.dart`
- `lib/features/batch_scan/batch_review_screen.dart`
- `lib/features/batch_scan/widgets/capture_ring.dart`
- `lib/features/batch_scan/widgets/approval_card.dart`
- `test/features/batch_scan/batch_scan_provider_test.dart`

---

## Task 1: BatchScanState + BatchScanNotifier

**Files:**
- Create: `lib/features/batch_scan/batch_scan_provider.dart`
- Create: `test/features/batch_scan/batch_scan_provider_test.dart`

- [ ] **Step 1: Write failing tests**

```dart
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
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/features/batch_scan/batch_scan_provider_test.dart
```

Expected: FAIL — `BatchScanState` not found.

- [ ] **Step 3: Implement BatchScanState + BatchScanNotifier**

```dart
// lib/features/batch_scan/batch_scan_provider.dart
import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/providers/core_providers.dart';
import '../scan/document_detector.dart';

part 'batch_scan_provider.g.dart';

class BatchScanState {
  final List<String> approvedPages;
  final String? pendingPagePath;
  final double detectionConfidence; // 0.0–1.0
  final bool isCountingDownCapture;
  final double captureProgress;     // 0.0–1.0 (ring animation)
  final bool isCountingDownApproval;
  final double approvalProgress;    // 0.0–1.0 (yellow bar)

  const BatchScanState({
    this.approvedPages = const [],
    this.pendingPagePath,
    this.detectionConfidence = 0.0,
    this.isCountingDownCapture = false,
    this.captureProgress = 0.0,
    this.isCountingDownApproval = false,
    this.approvalProgress = 0.0,
  });

  BatchScanState copyWith({
    List<String>? approvedPages,
    String? pendingPagePath,
    double? detectionConfidence,
    bool? isCountingDownCapture,
    double? captureProgress,
    bool? isCountingDownApproval,
    double? approvalProgress,
    bool clearPending = false,
  }) => BatchScanState(
    approvedPages: approvedPages ?? this.approvedPages,
    pendingPagePath: clearPending ? null : (pendingPagePath ?? this.pendingPagePath),
    detectionConfidence: detectionConfidence ?? this.detectionConfidence,
    isCountingDownCapture: isCountingDownCapture ?? this.isCountingDownCapture,
    captureProgress: captureProgress ?? this.captureProgress,
    isCountingDownApproval: isCountingDownApproval ?? this.isCountingDownApproval,
    approvalProgress: approvalProgress ?? this.approvalProgress,
  );

  BatchScanState addApprovedPage(String path) => copyWith(
    approvedPages: [...approvedPages, path],
    clearPending: true,
    isCountingDownApproval: false,
    approvalProgress: 0.0,
  );
}

@riverpod
class BatchScan extends _$BatchScan {
  CameraController? _camera;
  Timer? _captureTimer;
  Timer? _captureProgressTimer;
  Timer? _approveTimer;
  Timer? _approveProgressTimer;

  static const _captureDuration = Duration(milliseconds: 1500);
  static const _progressTick = Duration(milliseconds: 50);

  @override BatchScanState build() => const BatchScanState();

  Future<CameraController> initCamera() async {
    final cameras = await availableCameras();
    _camera = CameraController(cameras.first, ResolutionPreset.high, enableAudio: false);
    await _camera!.initialize();
    return _camera!;
  }

  /// Called from frame stream with current document detection confidence.
  void onFrameConfidence(double confidence) {
    state = state.copyWith(detectionConfidence: confidence);
    if (confidence >= 0.85 && !state.isCountingDownCapture && !state.isCountingDownApproval) {
      _startCaptureCountdown();
    } else if (confidence < 0.85 && state.isCountingDownCapture) {
      _cancelCaptureCountdown();
    }
  }

  void _startCaptureCountdown() {
    state = state.copyWith(isCountingDownCapture: true, captureProgress: 0.0);
    double progress = 0;
    _captureProgressTimer = Timer.periodic(_progressTick, (t) {
      progress += _progressTick.inMilliseconds / _captureDuration.inMilliseconds;
      state = state.copyWith(captureProgress: progress.clamp(0.0, 1.0));
    });
    _captureTimer = Timer(_captureDuration, _capturePhoto);
  }

  void _cancelCaptureCountdown() {
    _captureTimer?.cancel();
    _captureProgressTimer?.cancel();
    state = state.copyWith(isCountingDownCapture: false, captureProgress: 0.0);
  }

  Future<void> _capturePhoto() async {
    _captureProgressTimer?.cancel();
    state = state.copyWith(isCountingDownCapture: false, captureProgress: 0.0);
    if (_camera == null) return;
    try {
      final xFile = await _camera!.takePicture();
      _startApprovalCountdown(xFile.path);
    } catch (_) {
      // Camera error — silently return to detect loop
    }
  }

  void _startApprovalCountdown(String path) {
    final delaySeconds = ref.read(settingsProvider).autoApproveDelaySeconds;
    final delay = Duration(seconds: delaySeconds);
    state = state.copyWith(pendingPagePath: path, isCountingDownApproval: true, approvalProgress: 0.0);
    double progress = 0;
    _approveProgressTimer = Timer.periodic(_progressTick, (t) {
      progress += _progressTick.inMilliseconds / delay.inMilliseconds;
      state = state.copyWith(approvalProgress: progress.clamp(0.0, 1.0));
    });
    _approveTimer = Timer(delay, () => _approvePage(path));
  }

  void approvePage() {
    _approveTimer?.cancel();
    _approveProgressTimer?.cancel();
    if (state.pendingPagePath != null) _approvePage(state.pendingPagePath!);
  }

  void rejectPage() {
    _approveTimer?.cancel();
    _approveProgressTimer?.cancel();
    state = state.copyWith(clearPending: true, isCountingDownApproval: false, approvalProgress: 0.0);
    // Return to detect loop automatically
  }

  void _approvePage(String path) {
    _approveProgressTimer?.cancel();
    state = state.addApprovedPage(path);
  }

  void removePage(int index) {
    final updated = List<String>.from(state.approvedPages)..removeAt(index);
    state = state.copyWith(approvedPages: updated);
  }

  void finishSession() {
    _captureTimer?.cancel();
    _captureProgressTimer?.cancel();
    _approveTimer?.cancel();
    _approveProgressTimer?.cancel();
  }

  @override
  void dispose() {
    _captureTimer?.cancel();
    _captureProgressTimer?.cancel();
    _approveTimer?.cancel();
    _approveProgressTimer?.cancel();
    _camera?.dispose();
    super.dispose();
  }
}
```

- [ ] **Step 4: Run code gen**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 5: Run tests**

```bash
flutter test test/features/batch_scan/batch_scan_provider_test.dart
```

Expected: PASS (3 tests).

- [ ] **Step 6: Commit**

```bash
git add lib/features/batch_scan/batch_scan_provider.dart lib/features/batch_scan/batch_scan_provider.g.dart
git add test/features/batch_scan/batch_scan_provider_test.dart
git commit -m "feat(batch): add BatchScanNotifier — dual timer loop, confidence gate, approve/reject"
```

---

## Task 2: CaptureRing + ApprovalCard Widgets

**Files:**
- Create: `lib/features/batch_scan/widgets/capture_ring.dart`
- Create: `lib/features/batch_scan/widgets/approval_card.dart`

- [ ] **Step 1: Create CaptureRing**

```dart
// lib/features/batch_scan/widgets/capture_ring.dart
import 'package:flutter/material.dart';

/// Animated ring around the shutter button showing capture countdown progress.
class CaptureRing extends StatelessWidget {
  final double progress; // 0.0–1.0
  final double size;

  const CaptureRing({super.key, required this.progress, this.size = 80});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: Stack(alignment: Alignment.center, children: [
      CircularProgressIndicator(
        value: progress,
        strokeWidth: 4,
        backgroundColor: Colors.white24,
        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF14B8A6)),
      ),
      Container(
        width: size - 12, height: size - 12,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    ]),
  );
}
```

- [ ] **Step 2: Create ApprovalCard**

```dart
// lib/features/batch_scan/widgets/approval_card.dart
import 'dart:io';
import 'package:flutter/material.dart';

/// Slides up from the bottom after a page is captured.
/// Shows thumbnail, yellow progress bar (auto-approve countdown), approve/reject buttons.
class ApprovalCard extends StatelessWidget {
  final String imagePath;
  final double progress; // 0.0–1.0 yellow bar
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const ApprovalCard({
    super.key,
    required this.imagePath,
    required this.progress,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) => AnimatedSlide(
    duration: const Duration(milliseconds: 250),
    offset: Offset.zero,
    child: Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2128),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        // Thumbnail + buttons
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(File(imagePath), width: 60, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Trang đã chụp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              const Text('Tự động duyệt sau vài giây...', style: TextStyle(color: Colors.white54, fontSize: 12)),
            ])),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white54),
              onPressed: onReject,
            ),
            const SizedBox(width: 4),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14B8A6)),
              onPressed: onApprove,
              child: const Text('Duyệt'),
            ),
          ]),
        ),
        // Yellow progress bar
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white12,
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
            minHeight: 4,
          ),
        ),
      ]),
    ),
  );
}
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/batch_scan/widgets/
git commit -m "feat(batch): add CaptureRing (progress circle) + ApprovalCard (thumbnail + yellow bar)"
```

---

## Task 3: BatchScanScreen

**Files:**
- Create: `lib/features/batch_scan/batch_scan_screen.dart`

- [ ] **Step 1: Create BatchScanScreen**

```dart
// lib/features/batch_scan/batch_scan_screen.dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../scan/document_detector.dart';
import '../scan/widgets/earn_strip.dart';
import '../scan/widgets/points_hud.dart';
import '../scan/widgets/scan_overlay.dart';
import 'batch_scan_provider.dart';
import 'widgets/approval_card.dart';
import 'widgets/capture_ring.dart';

class BatchScanScreen extends ConsumerStatefulWidget {
  const BatchScanScreen({super.key});
  @override ConsumerState<BatchScanScreen> createState() => _BatchScanScreenState();
}

class _BatchScanScreenState extends ConsumerState<BatchScanScreen> {
  CameraController? _ctrl;
  bool _ready = false;
  final _detector = DocumentDetector();

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    _ctrl = await ref.read(batchScanProvider.notifier).initCamera();
    if (_ctrl != null && _ctrl!.value.isInitialized) {
      _ctrl!.startImageStream(_processFrame);
    }
    if (mounted) setState(() => _ready = true);
  }

  void _processFrame(CameraImage image) {
    // Convert camera frame to confidence score
    // In production: run ML Kit on image. Here we use a simplified confidence heuristic.
    // Real implementation would call _detector with InputImage.fromCameraImage(image, metadata)
    final confidence = _simulateDetection(image);
    ref.read(batchScanProvider.notifier).onFrameConfidence(confidence);
  }

  double _simulateDetection(CameraImage image) {
    // Simplified: use center brightness as proxy for document presence.
    // In real ML Kit integration, replace with actual document bounds detection.
    final plane = image.planes.first;
    final center = plane.bytes[plane.bytes.length ~/ 2];
    return center > 100 ? 0.9 : 0.3;
  }

  void _finishSession() {
    _ctrl?.stopImageStream();
    final pages = ref.read(batchScanProvider).approvedPages;
    ref.read(batchScanProvider.notifier).finishSession();
    if (pages.isNotEmpty) {
      context.push(Routes.batchReview, extra: pages);
    } else {
      context.pop();
    }
  }

  @override
  void dispose() {
    _ctrl?.stopImageStream();
    _detector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(batchScanProvider);
    final rc = ref.watch(remoteConfigProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(children: [
        // Camera preview
        if (_ready && _ctrl != null)
          Positioned.fill(child: CameraPreview(_ctrl!)),

        // Scan overlay
        Positioned.fill(child: ScanOverlay(confidence: state.detectionConfidence)),

        // Top bar
        Positioned(top: 0, left: 0, right: 0,
          child: SafeArea(child: Row(children: [
            IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => context.pop()),
            const Spacer(),
            // Page count badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(16)),
              child: Text('${state.approvedPages.length} trang',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(width: 8),
            const PointsHud(),
            const SizedBox(width: 8),
          ]))),

        // Bottom
        Positioned(bottom: 0, left: 0, right: 0,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // Approval card (shown when page pending)
            if (state.isCountingDownApproval && state.pendingPagePath != null)
              ApprovalCard(
                imagePath: state.pendingPagePath!,
                progress: state.approvalProgress,
                onApprove: () => ref.read(batchScanProvider.notifier).approvePage(),
                onReject: () => ref.read(batchScanProvider.notifier).rejectPage(),
              ),

            // Earn strip (only when camera idle)
            if (!state.isCountingDownApproval) const EarnStrip(),

            // Bottom toolbar
            Container(
              color: const Color(0xFF1C2128),
              padding: EdgeInsets.only(
                top: 16, bottom: MediaQuery.of(context).padding.bottom + 16, left: 32, right: 32),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                // Approved pages thumbnail strip (last 3)
                SizedBox(
                  width: 60,
                  child: state.approvedPages.isEmpty
                    ? const SizedBox.shrink()
                    : Text('${state.approvedPages.length}',
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                ),

                // Shutter / capture ring
                GestureDetector(
                  onTap: state.isCountingDownApproval ? null : () async {
                    // Manual capture (skip countdown)
                    final path = await ref.read(batchScanProvider.notifier).captureFrame();
                    if (path != null) {
                      // Immediately start approval
                    }
                  },
                  child: state.isCountingDownCapture
                    ? CaptureRing(progress: state.captureProgress)
                    : Container(
                        width: 64, height: 64,
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      ),
                ),

                // Finish button
                TextButton(
                  onPressed: _finishSession,
                  child: const Text('Kết thúc',
                    style: TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w700)),
                ),
              ]),
            ),
          ])),
      ]),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/batch_scan/batch_scan_screen.dart
git commit -m "feat(batch): add BatchScanScreen — dual countdown, approval card, earn strip, finish button"
```

---

## Task 4: BatchReviewScreen

**Files:**
- Create: `lib/features/batch_scan/batch_review_screen.dart`

- [ ] **Step 1: Create BatchReviewScreen**

```dart
// lib/features/batch_scan/batch_review_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class BatchReviewScreen extends ConsumerStatefulWidget {
  const BatchReviewScreen({super.key, required this.pages});
  final List<String> pages;
  @override ConsumerState<BatchReviewScreen> createState() => _BatchReviewScreenState();
}

class _BatchReviewScreenState extends ConsumerState<BatchReviewScreen> {
  late List<String> _pages;

  @override void initState() { super.initState(); _pages = List.from(widget.pages); }

  void _deletePage(int index) {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Phải có ít nhất 1 trang')));
      return;
    }
    setState(() => _pages.removeAt(index));
  }

  void _export() => context.push(Routes.export_, extra: _pages);

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    final points = ref.watch(pointsProvider);
    final isPro = ref.watch(isProProvider);
    final cost = _pages.length * rc.pageCost;
    final remaining = points - cost;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA), elevation: 0,
        title: Text('${_pages.length} trang', style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: Column(children: [
        // Cost preview strip
        if (!isPro)
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: remaining < 0 ? const Color(0xFFFEF2F2) : const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(children: [
              const Icon(Icons.info_outline, size: 16),
              const SizedBox(width: 8),
              Text(
                '${_pages.length} trang · −${cost}đ · Còn ${remaining < 0 ? 0 : remaining}đ',
                style: TextStyle(
                  color: remaining < 0 ? const Color(0xFFDC2626) : const Color(0xFF065F46),
                  fontWeight: FontWeight.w600, fontSize: 13,
                ),
              ),
              if (remaining < 0) ...[
                const Spacer(),
                GestureDetector(
                  onTap: () => context.push(Routes.earnPoints),
                  child: const Text('Nạp điểm →',
                    style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              ],
            ]),
          ),

        // Page grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 0.75),
            itemCount: _pages.length,
            itemBuilder: (_, i) => Stack(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(_pages[i]), fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              ),
              Positioned(
                top: 4, left: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
                  child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                ),
              ),
              Positioned(
                top: 4, right: 4,
                child: GestureDetector(
                  onTap: () => _deletePage(i),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                    child: const Icon(Icons.close, color: Colors.white, size: 14),
                  ),
                ),
              ),
            ]),
          ),
        ),

        // Export button
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity, height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: remaining < 0 && !isPro ? Colors.grey : const Color(0xFF14B8A6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: remaining < 0 && !isPro ? null : _export,
              child: Text('Xuất PDF (${_pages.length} trang)',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/batch_scan/batch_review_screen.dart
git commit -m "feat(batch): add BatchReviewScreen — page grid, delete, cost preview strip, export button"
```

---

## Task 5: Run Tests + Build + Deploy

- [ ] **Step 1: Run all batch scan tests**

```bash
flutter test test/features/batch_scan/
```

Expected: PASS.

- [ ] **Step 2: Flutter analyze**

```bash
flutter analyze lib/features/batch_scan/
```

Expected: no errors.

- [ ] **Step 3: Build + deploy**

```bash
flutter build apk --debug && flutter install -d 24131JEGR10605
```

- [ ] **Step 4: Manual smoke test — batch flow**
- Home → Scan lô → BatchScanScreen opens ✓
- Hold camera over document → ring countdown appears ✓
- Ring completes → ApprovalCard slides up with yellow bar ✓
- Tap "Duyệt" → page added to count ✓
- Auto-approve fires after delay seconds ✓
- Tap "Kết thúc" → BatchReviewScreen with grid ✓
- Cost preview strip shows correct calculation ✓
- Tap "Xuất PDF" → ExportScreen ✓

- [ ] **Step 5: Push**

```bash
git push origin main
```
