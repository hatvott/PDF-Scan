// lib/features/batch_scan/batch_scan_screen.dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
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
    try {
      _ctrl = await ref.read(batchScanProvider.notifier).initCamera();
      if (_ctrl != null && _ctrl!.value.isInitialized) {
        _ctrl!.startImageStream(_processFrame);
      }
      if (mounted) setState(() => _ready = true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera không khả dụng. Vui lòng cấp quyền camera trong Cài đặt.')),
        );
        context.pop();
      }
    }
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
    final l10n = AppLocalizations.of(context);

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
              child: Text(l10n.batchScanPages(state.approvedPages.length),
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
                    await ref.read(batchScanProvider.notifier).captureFrame();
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
                  child: Text(l10n.batchFinish,
                    style: const TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w700)),
                ),
              ]),
            ),
          ])),
      ]),
    );
  }
}
