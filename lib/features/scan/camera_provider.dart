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
  int _cameraIndex = 0;

  @override CameraState build() {
    ref.onDispose(() {
      _ctrl?.dispose();
      _detector.close();
    });
    return const CameraState();
  }

  Future<CameraController> initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      state = state.copyWith(status: CaptureStatus.error);
      throw StateError('No cameras available. Grant camera permission and try again.');
    }
    _cameraIndex = 0;
    _ctrl = CameraController(cameras[_cameraIndex], ResolutionPreset.high, enableAudio: false);
    await _ctrl!.initialize();
    return _ctrl!;
  }

  Future<CameraController?> flipCamera() async {
    final cameras = await availableCameras();
    if (cameras.length < 2) return _ctrl;
    await _ctrl?.dispose();
    _cameraIndex = (_cameraIndex + 1) % cameras.length;
    _ctrl = CameraController(cameras[_cameraIndex], ResolutionPreset.high, enableAudio: false);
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
}
