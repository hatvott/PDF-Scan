import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/ads/ad_manager.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/pdf/pdf_builder.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/file_size_formatter.dart';
import 'export_provider.dart';

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key, required this.imagePaths});

  final List<String> imagePaths;

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  final _adManager = AdManager();

  @override
  void initState() {
    super.initState();
    _adManager.setAdFree(ref.read(isProProvider));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(exportSessionProvider.notifier).init(widget.imagePaths);
    });
  }

  Future<void> _onSaveAndShare() async {
    final pdfPath =
        await ref.read(exportSessionProvider.notifier).buildPdf();

    if (!mounted) return;

    if (pdfPath == null) {
      final errorMessage = ref.read(exportSessionProvider).errorMessage;
      if (errorMessage == 'insufficientPoints') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Not enough points to export. Earn more points to continue.',
            ),
            action: SnackBarAction(
              label: 'Earn points',
              onPressed: () => context.push(Routes.earnPoints),
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Export failed. Please try again.')),
        );
      }
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _ExportSuccessSheet(
        pdfPath: pdfPath,
        adManager: _adManager,
        pagesScanned: widget.imagePaths.length,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final exportState = ref.watch(exportSessionProvider);
    final isBuilding = exportState.status == ExportStatus.building;
    final isDone = exportState.status == ExportStatus.done;
    final pageCount = widget.imagePaths.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Export PDF', style: AppTextStyles.screenTitle),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Quality section
                const Text('Quality', style: AppTextStyles.sectionTitle),
                const SizedBox(height: 12),
                ...CompressionPreset.values.map((preset) {
                  final isSelected = exportState.preset == preset;
                  final estimatedTotal =
                      preset.estimatedBytesPerPage * pageCount;
                  return _PresetTile(
                    preset: preset,
                    estimatedSize: FileSizeFormatter.format(estimatedTotal),
                    isSelected: isSelected,
                    onTap: () => ref
                        .read(exportSessionProvider.notifier)
                        .selectPreset(preset),
                  );
                }),

                const SizedBox(height: 24),

                // Summary section
                const Text('Summary', style: AppTextStyles.sectionTitle),
                const SizedBox(height: 12),
                _SummaryCard(
                  pageCount: pageCount,
                  estimatedSize: FileSizeFormatter.format(
                    exportState.preset.estimatedBytesPerPage * pageCount,
                  ),
                ),

                const SizedBox(height: 16),

                // Cost preview strip
                Consumer(builder: (context, ref, _) {
                  final pages = widget.imagePaths;
                  final rc = ref.watch(remoteConfigProvider);
                  final points = ref.watch(pointsProvider);
                  final cost = pages.length * rc.pageCost;
                  final remaining = points - cost;
                  final isPro = ref.watch(isProProvider);

                  if (isPro) return const SizedBox.shrink();

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: remaining < 0 ? const Color(0xFFFEF2F2) : const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      AppLocalizations.of(context).deductPreview(pages.length, cost, remaining < 0 ? 0 : remaining),
                      style: TextStyle(
                        color: remaining < 0 ? const Color(0xFFDC2626) : const Color(0xFF065F46),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          // Bottom bar
          _BottomBar(isBuilding: isBuilding, isDone: isDone, onTap: _onSaveAndShare),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Preset tile
// ---------------------------------------------------------------------------

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.preset,
    required this.estimatedSize,
    required this.isSelected,
    required this.onTap,
  });

  final CompressionPreset preset;
  final String estimatedSize;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(preset.displayName, style: AppTextStyles.body),
                  const SizedBox(height: 2),
                  Text(
                    '~$estimatedSize total',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle,
                  color: AppColors.primary, size: 22),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Summary card
// ---------------------------------------------------------------------------

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.pageCount,
    required this.estimatedSize,
  });

  final int pageCount;
  final String estimatedSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _SummaryRow(
            label: 'Pages',
            value: '$pageCount',
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Estimated size',
            value: '~$estimatedSize',
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.caption),
        Text(value, style: AppTextStyles.body),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom bar
// ---------------------------------------------------------------------------

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.isBuilding, required this.isDone, required this.onTap});

  final bool isBuilding;
  final bool isDone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDisabled = isBuilding || isDone;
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
          onPressed: isDisabled ? null : onTap,
          child: isBuilding
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text('Save & Share', style: AppTextStyles.button),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Export success bottom sheet
// ---------------------------------------------------------------------------

class _ExportSuccessSheet extends StatefulWidget {
  const _ExportSuccessSheet({
    required this.pdfPath,
    required this.adManager,
    required this.pagesScanned,
  });

  final String pdfPath;
  final AdManager adManager;
  final int pagesScanned;

  @override
  State<_ExportSuccessSheet> createState() => _ExportSuccessSheetState();
}

class _ExportSuccessSheetState extends State<_ExportSuccessSheet> {
  @override
  void initState() {
    super.initState();
    widget.adManager.recordExport();
  }

  Future<void> _onShare() async {
    await Share.shareXFiles([XFile(widget.pdfPath)]);
  }

  Future<void> _onDone() async {
    if (mounted) Navigator.of(context).pop();
    await widget.adManager.showInterstitialIfEligible();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),

            // Success icon
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: AppColors.success,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(l10n.exportSuccess, style: AppTextStyles.sectionTitle),
            const SizedBox(height: 8),

            // No watermark line
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.verified_outlined,
                    size: 16, color: AppColors.success),
                const SizedBox(width: 4),
                Text(
                  l10n.noWatermark,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Transaction card
            _TransactionCard(pagesScanned: widget.pagesScanned),
            const SizedBox(height: 28),

            // Share button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _onShare,
                child: Text(l10n.exportShare, style: AppTextStyles.button),
              ),
            ),
            const SizedBox(height: 10),

            // Done button
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: _onDone,
                child: Text(
                  l10n.done,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Transaction card (shown in export success sheet)
// ---------------------------------------------------------------------------

class _TransactionCard extends ConsumerWidget {
  final int pagesScanned;
  const _TransactionCard({required this.pagesScanned});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final rc = ref.watch(remoteConfigProvider);
    final points = ref.watch(pointsProvider);
    final cost = pagesScanned * rc.pageCost;
    final isPro = ref.watch(isProProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF6EE7B7)),
      ),
      child: Column(children: [
        Row(children: [
          const Icon(Icons.check_circle, color: Color(0xFF10B981)),
          const SizedBox(width: 8),
          Text(l10n.exportSuccess, style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF065F46))),
        ]),
        const SizedBox(height: 8),
        Text('✅ ${l10n.noWatermark}', style: const TextStyle(color: Color(0xFF065F46), fontSize: 13)),
        if (!isPro) ...[
          const Divider(color: Color(0xFF6EE7B7), height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(l10n.pointsSpent(cost), style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
            Text(l10n.pointsRemaining(points), style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF065F46), fontSize: 13)),
          ]),
        ],
      ]),
    );
  }
}
