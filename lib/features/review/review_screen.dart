import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'review_provider.dart';

class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.imagePaths});

  final List<String> imagePaths;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(reviewSessionProvider.notifier).init(widget.imagePaths);
    });
  }

  Future<void> _onAddPages() async {
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage();
    if (picked.isEmpty) return;
    final paths = picked.map((xf) => xf.path).toList();
    ref.read(reviewSessionProvider.notifier).addPages(paths);
  }

  void _onDelete(int index, int total) {
    if (total <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Need at least 1 page')),
      );
      return;
    }
    ref.read(reviewSessionProvider.notifier).deletePage(index);
  }

  void _onExport(List<String> paths) {
    context.go(Routes.export, extra: paths);
  }

  @override
  Widget build(BuildContext context) {
    final pages = ref.watch(reviewSessionProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Review Pages', style: AppTextStyles.screenTitle),
            Text(
              '${pages.length} ${pages.length == 1 ? 'page' : 'pages'}',
              style: AppTextStyles.caption,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_photo_alternate_outlined),
            tooltip: 'Add pages',
            onPressed: _onAddPages,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: pages.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ReorderableListView.builder(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 12),
                    itemCount: pages.length,
                    onReorderItem: (oldIndex, newIndex) {
                      ref
                          .read(reviewSessionProvider.notifier)
                          .reorder(oldIndex, newIndex);
                    },
                    itemBuilder: (context, index) {
                      final path = pages[index];
                      return _PageRow(
                        key: ValueKey(path + index.toString()),
                        imagePath: path,
                        pageNumber: index + 1,
                        onDelete: () => _onDelete(index, pages.length),
                      );
                    },
                  ),
          ),
          _BottomBar(
            enabled: pages.isNotEmpty,
            onExport: () => _onExport(pages),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page row
// ---------------------------------------------------------------------------

class _PageRow extends StatelessWidget {
  const _PageRow({
    super.key,
    required this.imagePath,
    required this.pageNumber,
    required this.onDelete,
  });

  final String imagePath;
  final int pageNumber;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Drag handle
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Icon(Icons.drag_handle, color: AppColors.textSecondary),
          ),

          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.file(
              File(imagePath),
              height: 80,
              width: 60,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 80,
                width: 60,
                child: Icon(Icons.broken_image_outlined,
                    color: AppColors.textSecondary),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Page number
          Expanded(
            child: Text(
              'Page $pageNumber',
              style: AppTextStyles.body,
            ),
          ),

          // Delete button
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom bar
// ---------------------------------------------------------------------------

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.enabled, required this.onExport});

  final bool enabled;
  final VoidCallback onExport;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: enabled ? onExport : null,
          child: const Text('Export PDF', style: AppTextStyles.button),
        ),
      ),
    );
  }
}
