import 'package:flutter/material.dart';
import '../../core/tips/feature_tip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils/share_files.dart';

import '../../core/providers/core_providers.dart';
import '../../core/support/prompt_policy.dart';
import '../support/donate_sheet.dart';
import 'package:in_app_review/in_app_review.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/pdf/pdf_builder.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/file_size_formatter.dart';
import '../../core/premium/premium_feature.dart';
import '../premium/premium_gate.dart';
import '../premium/scan_gate.dart';
import 'export_provider.dart';

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen(
      {super.key, required this.groups, this.autoStart = false});

  final List<List<String>> groups;

  /// Build and share right away with the default preset (one-tap export).
  final bool autoStart;

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  // Trial pages are counted once per export, only when the PDFs are built.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(exportSessionProvider.notifier).init(widget.groups);
      if (!widget.autoStart) AppTips.export(context);
      if (widget.autoStart) _onSaveAndShare();
    });
  }

  Future<void> _onSaveAndShare() async {
    final pdfPaths =
        await ref.read(exportSessionProvider.notifier).buildPdfs();

    if (!mounted) return;

    if (pdfPaths == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).exportFailed)),
      );
      return;
    }

    if (!_counted) {
      _counted = true;
      await recordScannedPages(
          ref, widget.groups.fold(0, (n, g) => n + g.length));
      if (!mounted) return;
    }

    final prompt =
        await PromptPolicy(ref.read(sharedPrefsProvider)).onExportSuccess();
    if (!mounted) return;
    final done = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _ExportSuccessSheet(
        pdfPaths: pdfPaths,
        overLimit: ref.read(exportSessionProvider).overLimit,
        showDonate: prompt == SupportPrompt.donate,
        showRate: prompt == SupportPrompt.rate,
      ),
    );
    // "Done" closes the export screen too; a dismissed sheet leaves it open
    // so the files can still be shared.
    if (done == true && mounted) context.go(Routes.home);
  }

  Future<void> _shareAgain() async {
    final paths = ref.read(exportSessionProvider).pdfPaths;
    await shareFiles(context, paths);
  }

  @override
  Widget build(BuildContext context) {
    final exportState = ref.watch(exportSessionProvider);
    final isBuilding = exportState.status == ExportStatus.building;
    final isDone = exportState.status == ExportStatus.done;
    final fileCount = widget.groups.length;
    final pageCount = widget.groups.fold(0, (n, g) => n + g.length);
    final l10n = AppLocalizations.of(context);
    final access = ref.watch(premiumAccessProvider);

    return PopScope(
      // Leaving mid-build would hide the progress of a long batch export.
      canPop: !isBuilding,
      child: Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: Text(l10n.exportPdf, style: AppTextStyles.screenTitle),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Quality section
                Text(l10n.exportQualitySection, style: AppTextStyles.sectionTitle),
                const SizedBox(height: 12),
                ...CompressionPreset.values.map((preset) {
                  final isSelected = exportState.preset == preset;
                  final cap = preset.maxBytes;
                  return _PresetTile(
                    label: switch (preset) {
                      CompressionPreset.under2mb => l10n.presetUnder2mb,
                      CompressionPreset.under5mb => l10n.presetUnder5mb,
                      CompressionPreset.bestQuality => l10n.presetBest,
                      CompressionPreset.balanced => l10n.presetBalanced,
                      CompressionPreset.smallFile => l10n.presetSmall,
                      CompressionPreset.emailSize => l10n.presetEmail,
                    },
                    caption: cap != null
                        ? l10n.presetCapCaption
                        : l10n.presetTotalCaption(FileSizeFormatter.format(
                            preset.estimatedBytesPerPage * pageCount)),
                    isSelected: isSelected,
                    onTap: () => ref
                        .read(exportSessionProvider.notifier)
                        .selectPreset(preset),
                  );
                }),

                const SizedBox(height: 24),

                // Advanced options (advanced plan once the paywall is on)
                Text(l10n.exportAdvancedSection,
                    style: AppTextStyles.sectionTitle),
                const SizedBox(height: 8),
                _OptionTile(
                  title: l10n.optSearchable,
                  caption: l10n.optSearchableDesc,
                  value: exportState.searchable,
                  locked: access.isLocked(PremiumFeature.searchablePdf),
                  lockLabel: l10n.premiumLockedBadge,
                  onChanged: (v) {
                    if (v && !ensurePremium(context, ref, PremiumFeature.searchablePdf)) return;
                    ref.read(exportSessionProvider.notifier).setOption(searchable: v);
                  },
                ),
                _OptionTile(
                  title: l10n.optAutoName,
                  caption: l10n.optAutoNameDesc,
                  value: exportState.autoName,
                  locked: access.isLocked(PremiumFeature.autoName),
                  lockLabel: l10n.premiumLockedBadge,
                  onChanged: (v) {
                    if (v && !ensurePremium(context, ref, PremiumFeature.autoName)) return;
                    ref.read(exportSessionProvider.notifier).setOption(autoName: v);
                  },
                ),
                _OptionTile(
                  title: l10n.optAiClean,
                  caption: l10n.optAiCleanDesc,
                  value: exportState.aiClean,
                  locked: access.isLocked(PremiumFeature.aiClean),
                  lockLabel: l10n.premiumLockedBadge,
                  onChanged: (v) {
                    if (v && !ensurePremium(context, ref, PremiumFeature.aiClean)) return;
                    ref.read(exportSessionProvider.notifier).setOption(aiClean: v);
                  },
                ),

                const SizedBox(height: 24),

                // Summary section
                Text(l10n.exportSummarySection, style: AppTextStyles.sectionTitle),
                const SizedBox(height: 12),
                _SummaryCard(
                  pagesLabel: l10n.exportPagesLabel,
                  sizeLabel: l10n.exportEstimatedSize,
                  pageCount: pageCount,
                  estimatedSize: exportState.preset.maxBytes != null
                      ? '≤ ${FileSizeFormatter.format(exportState.preset.maxBytes! * fileCount)}'
                      : '~${FileSizeFormatter.format(exportState.preset.estimatedBytesPerPage * pageCount)}',
                ),
                if (fileCount > 1) ...[
                  const SizedBox(height: 8),
                  Text(l10n.pdfFileCount(fileCount), style: AppTextStyles.body),
                ],
              ],
            ),
          ),

          // Bottom bar
          _BottomBar(
            isBuilding: isBuilding,
            isDone: isDone,
            onTap: isDone ? _shareAgain : _onSaveAndShare,
          ),
        ],
      ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Preset tile
// ---------------------------------------------------------------------------

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.label,
    required this.caption,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String caption;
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
                  Text(label, style: AppTextStyles.body),
                  const SizedBox(height: 2),
                  Text(caption, style: AppTextStyles.caption),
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
// Option tile (advanced options)
// ---------------------------------------------------------------------------

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.caption,
    required this.value,
    required this.locked,
    required this.lockLabel,
    required this.onChanged,
  });

  final String title;
  final String caption;
  final bool value;
  final bool locked;
  final String lockLabel;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      value: value && !locked,
      onChanged: onChanged,
      title: Row(children: [
        Flexible(child: Text(title, style: AppTextStyles.body)),
        if (locked) ...[
          const SizedBox(width: 8),
          const Icon(Icons.lock_outline, size: 14, color: AppColors.primary),
          const SizedBox(width: 2),
          Text(lockLabel,
              style: const TextStyle(fontSize: 12, color: AppColors.primary)),
        ],
      ]),
      subtitle: Text(caption, style: AppTextStyles.caption),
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
    required this.pagesLabel,
    required this.sizeLabel,
  });

  final String pagesLabel;
  final String sizeLabel;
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
            label: pagesLabel,
            value: '$pageCount',
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: sizeLabel,
            value: estimatedSize,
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
    final l10n = AppLocalizations.of(context);
    final isDisabled = isBuilding;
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
          onPressed: isDisabled ? null : onTap,
          child: isBuilding
              ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.onPrimary),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(l10n.exportBuilding, style: AppTextStyles.button),
                ])
              : Text(isDone ? l10n.exportShare : l10n.exportSaveAndShare,
                  style: AppTextStyles.button),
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
    required this.pdfPaths,
    required this.overLimit,
    this.showDonate = false,
    this.showRate = false,
  });

  final List<String> pdfPaths;
  final bool overLimit;
  final bool showDonate;
  final bool showRate;

  @override
  State<_ExportSuccessSheet> createState() => _ExportSuccessSheetState();
}

class _ExportSuccessSheetState extends State<_ExportSuccessSheet> {
  Future<void> _onShare() async {
    await shareFiles(context, widget.pdfPaths);
  }

  void _onDone() => Navigator.of(context).pop(true);

  int _stars = 0;

  /// Subtle rating: the store dialog only opens for 4-5 stars; lower ratings
  /// just get a thank-you and never leave the device.
  Future<void> _onRate(int stars) async {
    setState(() => _stars = stars);
    if (stars < 4) return;
    try {
      final review = InAppReview.instance;
      if (await review.isAvailable()) await review.requestReview();
    } catch (_) {
      // Optional; never block the export.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: SingleChildScrollView(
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

            if (widget.pdfPaths.length > 1) ...[
              const SizedBox(height: 8),
              Text(l10n.pdfFileCount(widget.pdfPaths.length),
                  style: AppTextStyles.body),
            ],
            if (widget.overLimit) ...[
              const SizedBox(height: 8),
              Text(l10n.sizeLimitMissed,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.warning, fontSize: 13)),
            ],
            const SizedBox(height: 12),

            if (widget.showRate) ...[
              Text(_stars == 0 ? l10n.rateAsk : l10n.rateThanks,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 1; i <= 5; i++)
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: _stars == 0 ? () => _onRate(i) : null,
                      icon: Icon(
                        i <= _stars ? Icons.star_rounded : Icons.star_outline_rounded,
                        color: AppColors.warning,
                        size: 30,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            if (widget.showDonate) ...[
              const DonateCard(),
              const SizedBox(height: 12),
            ],

            // Share button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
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
