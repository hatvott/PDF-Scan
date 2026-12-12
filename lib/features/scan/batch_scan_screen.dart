// lib/features/scan/batch_scan_screen.dart
// Stub — full implementation in Phase 2 batch-scan feature
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class BatchScanScreen extends StatelessWidget {
  const BatchScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Scan lô', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.burst_mode_rounded, size: 64, color: AppColors.primary),
            SizedBox(height: 16),
            Text('Scan lô sẽ có trong phiên bản tiếp theo.',
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
