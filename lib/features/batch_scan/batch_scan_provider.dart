// lib/features/batch_scan/batch_scan_provider.dart
import 'dart:async';
import 'package:camera/camera.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/providers/core_providers.dart';

part 'batch_scan_provider.g.dart';

class BatchScanState {
  final List<String> approvedPages;
  final String? pendingPagePath;
  final double detectionConfidence; // 0.0â€“1.0
  final bool isCountingDownCapture;
  final double captureProgress;     // 0.0â€“1.0 (ring animation)
  final bool isCountingDownApproval;
  final double approvalProgress;    // 0.0â€“1.0 (yellow bar)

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

  @override BatchScanState build() {
    ref.onDispose(() {
      _captureTimer?.cancel();
      _captureProgressTimer?.cancel();
      _approveTimer?.cancel();
      _approveProgressTimer?.cancel();
      _camera?.dispose();
    });
    return const BatchScanState();
  }

  Future<CameraController> initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      throw StateError('No cameras available. Grant camera permission and try again.');
    }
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
      // Camera error â€” silently return to detect loop
    }
  }

  /// Public method for manual capture (called from UI shutter button).
  Future<String?> captureFrame() async {
    if (_camera == null) return null;
    // Cancel any in-progress auto-capture countdown so the pending _captureTimer
    // does not also fire _capturePhoto() after this manual capture completes,
    // which would otherwise produce two takePicture() calls and two approval
    // timers running concurrently.
    _cancelCaptureCountdown();
    try {
      final xFile = await _camera!.takePicture();
      _startApprovalCountdown(xFile.path);
      return xFile.path;
    } catch (_) {
      return null;
    }
  }

  void _startApprovalCountdown(String path) {
    // Cancel any previous approval timers before starting a new one so that
    // back-to-back calls cannot accumulate and fire multiple _approvePage().
    _approveTimer?.cancel();
    _approveProgressTimer?.cancel();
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

}
