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
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Trang đã chụp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              SizedBox(height: 4),
              Text('Tự động duyệt sau vài giây...', style: TextStyle(color: Colors.white54, fontSize: 12)),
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
