import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/permissions/permission_service.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../premium/scan_gate.dart';
import 'scan_provider.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  final bool _isImporting = false;

  // ---------------------------------------------------------------------------
  // Camera permission helpers
  // ---------------------------------------------------------------------------

  Future<bool> _ensureCameraPermission() async {
    if (await PermissionService.isCameraGranted()) return true;

    final granted = await PermissionService.requestCamera();
    if (granted) return true;

    if (!mounted) return false;
    await _showPermissionDeniedDialog();
    return false;
  }

  Future<void> _showPermissionDeniedDialog() async {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Camera access needed'),
        content: const Text(
          'To scan documents, TrayScan needs access to your camera. '
          'Please allow camera access in your device settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Not now'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              PermissionService.openSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Scan button handler
  // ---------------------------------------------------------------------------

  Future<void> _onScanTapped() async {
    // Trial used up and no subscription (paywall on): open it, do not scan.
    // Pages are counted later, when the user confirms the export.
    final budget = requestScanBudget(context, ref);
    if (budget == 0) return;

    final hasPermission = await _ensureCameraPermission();
    if (!hasPermission) return;

    final paths =
        await ref.read(scanSessionProvider.notifier).scan(maxPages: budget);

    if (!mounted) return;

    final status = ref.read(scanSessionProvider);

    if (paths.isNotEmpty) {
      context.push(Routes.batchReview, extra: paths);
      return;
    }

    if (status == ScanStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Scan failed. Please try again.')),
      );
    }
    // If idle (cancelled), stay on screen — nothing to do.
  }

  // ---------------------------------------------------------------------------
  // Import from Photos handler
  // ---------------------------------------------------------------------------

  Future<void> _onImportTapped() async {
    // TODO: Re-add image_picker when added to pubspec (Plan 2 gallery import).
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Gallery import coming soon')),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final scanStatus = ref.watch(scanSessionProvider);
    final isScanning = scanStatus == ScanStatus.scanning;
    final isBusy = isScanning || _isImporting;

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: isBusy ? null : () => context.pop(),
        ),
        title: const Text(
          'Scan Document',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: isBusy
                ? const CircularProgressIndicator(color: Colors.white)
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.document_scanner_outlined,
                        size: 96,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Tap to scan your document',
                        style: AppTextStyles.body.copyWith(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 48),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.onPrimary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _onScanTapped,
                          child: const Text(
                            'Scan Document',
                            style: AppTextStyles.button,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: _onImportTapped,
                        child: const Text(
                          'Import from Photos',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
