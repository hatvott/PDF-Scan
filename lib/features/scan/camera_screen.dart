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
    try {
      _ctrl = await ref.read(cameraSessionProvider.notifier).initCamera();
      if (mounted) setState(() => _cameraReady = true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera không khả dụng. Vui lòng cấp quyền camera trong Cài đặt.')),
        );
        context.pop();
      }
    }
  }

  Future<void> _flipCamera() async {
    final newCtrl = await ref.read(cameraSessionProvider.notifier).flipCamera();
    if (mounted && newCtrl != null) setState(() => _ctrl = newCtrl);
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
              onFlipCamera: _flipCamera,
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
            ? const Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.black54)))
            : const Icon(Icons.camera_alt, color: Colors.black54, size: 32),
        ),
      ),
      IconButton(
        icon: const Icon(Icons.flip_camera_android, color: Colors.white, size: 28),
        onPressed: onFlipCamera,
      ),
    ]),
  );
}
