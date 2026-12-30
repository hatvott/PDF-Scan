import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../../core/tips/feature_tip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'enhance_provider.dart';
import 'image_filters.dart';

part 'enhance_screen.g.dart';

// ---------------------------------------------------------------------------
// Preview provider — returns the accurate, downscaled WYSIWYG preview bytes
// produced by the SAME algorithm as export. Riverpod caches the result per
// (imagePath, filter), so re-selecting a filter is instant. The GPU
// ColorFilter is only used as an instant placeholder while this computes.
// ---------------------------------------------------------------------------

@riverpod
Future<Uint8List> filterPreview(
  FilterPreviewRef ref,
  String imagePath,
  ImageFilter filter,
) async {
  return ImageFilters.previewBytes(imagePath, filter);
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class EnhanceScreen extends ConsumerStatefulWidget {
  const EnhanceScreen({super.key, required this.imagePaths});

  final List<String> imagePaths;

  @override
  ConsumerState<EnhanceScreen> createState() => _EnhanceScreenState();
}

class _EnhanceScreenState extends ConsumerState<EnhanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(enhanceSessionProvider.notifier);
      notifier.init(widget.imagePaths);
      // Default filter (Clean) is already set in build(); explicit select
      // ensures any future default change in provider is overridden here.
      notifier.selectFilter(ImageFilter.clean);
      AppTips.enhance(context);
    });
  }

  Future<void> _onApply(EnhanceState session) async {
    final processed =
        await ref.read(enhanceSessionProvider.notifier).applyAndGetPaths();
    if (!mounted) return;

    // If the user came from ReviewPagesScreen via "+ Trang", prepend the
    // existing pages so the full merged list is passed to /review instead
    // of replacing the session with only the newly scanned pages.
    final existingPages = ref.read(reviewSessionPagesProvider);
    if (existingPages != null) {
      ref.read(reviewSessionPagesProvider.notifier).state = null;
      context.go(Routes.review, extra: [...existingPages, ...processed]);
    } else {
      context.go(Routes.review, extra: processed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(enhanceSessionProvider);
    final firstPath =
        session.originalPaths.isNotEmpty ? session.originalPaths.first : null;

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
        title: const Text('Enhance', style: AppTextStyles.screenTitle),
      ),
      body: Column(
        children: [
          // ---- Preview ----
          Expanded(
            child: firstPath == null
                ? const Center(child: CircularProgressIndicator())
                : _PreviewPane(
                    imagePath: firstPath,
                    filter: session.selectedFilter,
                  ),
          ),

          // ---- Filter picker ----
          _FilterRow(
            selected: session.selectedFilter,
            onSelect: (filter) {
              ref
                  .read(enhanceSessionProvider.notifier)
                  .selectFilter(filter);
            },
          ),

          // ---- Bottom action bar ----
          _BottomBar(
            isProcessing: session.isProcessing,
            onApply: session.isProcessing || firstPath == null
                ? null
                : () => _onApply(session),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Preview pane — accurate WYSIWYG. Shows an instant GPU-approximated placeholder
// while the real downscaled preview (same algorithm as export) computes in an
// isolate, then swaps to the accurate bytes. Results are cached per filter, so
// re-selecting a filter is instant.
// ---------------------------------------------------------------------------

class _PreviewPane extends ConsumerWidget {
  const _PreviewPane({required this.imagePath, required this.filter});

  final String imagePath;
  final ImageFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final original = Image.file(
      File(imagePath),
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.broken_image_outlined,
            color: AppColors.textSecondary, size: 64),
      ),
    );

    // Original needs no processing — render the file directly.
    if (filter == ImageFilter.original) return original;

    // Instant GPU-approximated placeholder shown until the accurate preview
    // bytes arrive (typically a few tens of ms).
    final colorFilter = ImageFilters.colorFilterFor(filter);
    final placeholder = colorFilter == null
        ? original
        : ColorFiltered(colorFilter: colorFilter, child: original);

    final preview = ref.watch(filterPreviewProvider(imagePath, filter));
    return preview.when(
      data: (bytes) => Image.memory(
        bytes,
        fit: BoxFit.contain,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => placeholder,
      ),
      loading: () => placeholder,
      error: (_, __) => placeholder,
    );
  }
}

// ---------------------------------------------------------------------------
// Filter chip row
// ---------------------------------------------------------------------------

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.selected, required this.onSelect});

  final ImageFilter selected;
  final ValueChanged<ImageFilter> onSelect;

  static const _labels = {
    ImageFilter.original: 'Original',
    ImageFilter.clean: 'Clean',
    ImageFilter.bw: 'B&W',
    ImageFilter.grayscale: 'Grayscale',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: ImageFilter.values.map((filter) {
            final isSelected = filter == selected;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(
                  _labels[filter]!,
                  style: AppTextStyles.button.copyWith(
                    color: isSelected ? AppColors.onPrimary : AppColors.primary,
                    fontSize: 13,
                  ),
                ),
                selected: isSelected,
                onSelected: (_) => onSelect(filter),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surface,
                showCheckmark: false,
                side: BorderSide(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom bar
// ---------------------------------------------------------------------------

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.isProcessing, required this.onApply});

  final bool isProcessing;
  final VoidCallback? onApply;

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
            foregroundColor: AppColors.onPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onApply,
          child: isProcessing
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: AppColors.onPrimary,
                    strokeWidth: 2.5,
                  ),
                )
              : const Text('Apply & Continue', style: AppTextStyles.button),
        ),
      ),
    );
  }
}
