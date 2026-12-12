// lib/features/review/review_pages_screen.dart
import 'dart:io';
import '../../core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class ReviewPagesScreen extends ConsumerStatefulWidget {
  const ReviewPagesScreen({super.key, required this.imagePaths});
  final List<String> imagePaths;
  @override ConsumerState<ReviewPagesScreen> createState() => _ReviewPagesScreenState();
}

class _ReviewPagesScreenState extends ConsumerState<ReviewPagesScreen> {
  late List<String> _pages;

  @override
  void initState() {
    super.initState();
    _pages = List.from(widget.imagePaths);
  }

  @override
  void dispose() {
    // Clear stale page-append state so a subsequent fresh scan
    // never inherits pages from an abandoned "+ Trang" session.
    ref.read(reviewSessionPagesProvider.notifier).state = null;
    super.dispose();
  }

  void _onReorderItem(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = _pages.removeAt(oldIndex);
      _pages.insert(newIndex, item);
    });
  }

  void _deletePage(int index) {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).minOnePage)));
      return;
    }
    setState(() => _pages.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background, elevation: 0,
        title: Text(l10n.batchScanPages(_pages.length), style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        actions: [
          TextButton(
            onPressed: () {
              // Store current pages so EnhanceScreen can merge them with the
              // newly scanned pages instead of replacing the whole review session.
              ref.read(reviewSessionPagesProvider.notifier).state =
                  List<String>.from(_pages);
              context.push(Routes.scan);
            },
            child: Text(l10n.addPage, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Column(children: [
        // Reorderable page grid
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _pages.length,
            onReorder: _onReorderItem,
            buildDefaultDragHandles: false,
            itemBuilder: (_, i) => Padding(
              key: ValueKey(_pages[i]),
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                child: Row(children: [
                  ReorderableDragStartListener(
                    index: i,
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Icon(Icons.drag_handle, color: AppColors.textSecondary),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(File(_pages[i]), width: 60, height: 80, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(l10n.pageN(i + 1),
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
                    onPressed: () => _deletePage(i),
                  ),
                ]),
              ),
            ),
          ),
        ),

        // Export button
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity, height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: () =>
                context.push(Routes.export_, extra: _pages),
              child: Text(l10n.batchExportButton(_pages.length),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}
