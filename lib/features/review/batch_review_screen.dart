// lib/features/review/batch_review_screen.dart
// Stub — full implementation in Phase 2 batch-scan feature
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BatchReviewScreen extends StatelessWidget {
  const BatchReviewScreen({super.key, required this.pages});
  final List<String> pages;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: Text('${pages.length} trang (lô)',
          style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.preview_rounded, size: 64, color: Color(0xFF14B8A6)),
            SizedBox(height: 16),
            Text('Review lô sẽ có trong phiên bản tiếp theo.',
              style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
              textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
