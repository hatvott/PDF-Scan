import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'crop_provider.dart';

class CropScreen extends ConsumerStatefulWidget {
  const CropScreen({super.key, required this.imagePaths});

  final List<String> imagePaths;

  @override
  ConsumerState<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends ConsumerState<CropScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Defer to avoid calling notifier during build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cropSessionProvider.notifier).init(widget.imagePaths);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _deletePage(List<String> paths) {
    if (paths.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot delete the only page')),
      );
      return;
    }

    ref.read(cropSessionProvider.notifier).removePage(_currentPage);

    // Clamp page index after deletion.
    final newMax = paths.length - 2; // after removal, length = paths.length - 1
    if (_currentPage > newMax) {
      setState(() => _currentPage = newMax);
      _pageController.jumpToPage(newMax);
    }
  }

  void _onContinue(List<String> paths) {
    context.go(Routes.enhance, extra: List<String>.from(paths));
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(cropSessionProvider);
    final paths = session.imagePaths;

    // While initState PostFrameCallback hasn't fired yet, paths is [].
    // Show a loading indicator in that brief window.
    if (paths.isEmpty && widget.imagePaths.isNotEmpty) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Review Pages',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          // Page view fills available space above the bottom bar.
          Expanded(
            child: paths.isEmpty
                ? const SizedBox.shrink()
                : PageView.builder(
                    controller: _pageController,
                    itemCount: paths.length,
                    onPageChanged: (index) =>
                        setState(() => _currentPage = index),
                    itemBuilder: (context, index) {
                      return _PageItem(path: paths[index]);
                    },
                  ),
          ),

          // Bottom bar.
          _BottomBar(
            currentPage: _currentPage,
            totalPages: paths.length,
            onDelete: paths.isEmpty ? null : () => _deletePage(paths),
            onContinue: paths.isEmpty ? null : () => _onContinue(paths),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Single page image widget
// ---------------------------------------------------------------------------

class _PageItem extends StatelessWidget {
  const _PageItem({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    return Image.file(
      File(path),
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[800],
          child: const Center(
            child: Icon(Icons.broken_image_outlined, color: Colors.white54, size: 64),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom bar
// ---------------------------------------------------------------------------

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.currentPage,
    required this.totalPages,
    required this.onDelete,
    required this.onContinue,
  });

  final int currentPage;
  final int totalPages;
  final VoidCallback? onDelete;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      child: Row(
        children: [
          // Page indicator.
          Text(
            totalPages > 0 ? 'Page ${currentPage + 1} of $totalPages' : '',
            style: AppTextStyles.caption.copyWith(color: Colors.white70),
          ),

          const Spacer(),

          // Delete button.
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.white),
            tooltip: 'Delete Page',
            onPressed: onDelete,
          ),

          const SizedBox(width: 12),

          // Continue button.
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: onContinue,
            child: const Text('Continue', style: AppTextStyles.button),
          ),
        ],
      ),
    );
  }
}
