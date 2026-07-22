// lib/features/batch_scan/widgets/approval_card.dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/l10n/generated/app_localizations.dart';

/// Slides up from the bottom after a page is captured.
/// Shows thumbnail, yellow progress bar (auto-approve countdown), approve/reject buttons.
class ApprovalCard extends StatefulWidget {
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
  State<ApprovalCard> createState() => _ApprovalCardState();
}

class _ApprovalCardState extends State<ApprovalCard> {
  Offset _offset = const Offset(0, 1); // start off-screen bottom

  @override
  void initState() {
    super.initState();
    // Trigger slide-up after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _offset = Offset.zero);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedSlide(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
    offset: _offset,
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
              child: Image.file(File(widget.imagePath), width: 60, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.pageCaptured, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(l10n.batchAutoApprove, style: const TextStyle(color: Colors.white54, fontSize: 12)),
            ])),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white54),
              onPressed: widget.onReject,
            ),
            const SizedBox(width: 4),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14B8A6)),
              onPressed: widget.onApprove,
              child: Text(l10n.batchApprove),
            ),
          ]),
        ),
        // Yellow progress bar
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
          child: LinearProgressIndicator(
            value: widget.progress,
            backgroundColor: Colors.white12,
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
            minHeight: 4,
          ),
        ),
      ]),
    ),
  );
  }
}
