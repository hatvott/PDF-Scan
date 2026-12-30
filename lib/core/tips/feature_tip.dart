import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Một bước trong hướng dẫn: biểu tượng + câu ngắn.
class TipStep {
  const TipStep(this.icon, this.text);
  final IconData icon;
  final String text;
}

/// Hướng dẫn hiện đúng 1 lần cho mỗi tính năng ([id] lưu trong
/// SharedPreferences). Mở lại được bằng [FeatureTips.reset] (Cài đặt).
class FeatureTips {
  FeatureTips._();

  static const _prefix = 'tip_seen_';
  static bool _showing = false; // không chồng 2 hướng dẫn cùng lúc

  static Future<void> reset() async {
    final p = await SharedPreferences.getInstance();
    for (final k in p.getKeys().where((k) => k.startsWith(_prefix)).toList()) {
      await p.remove(k);
    }
  }

  /// Hiện hướng dẫn nếu [id] chưa xem; trả về khi người dùng đã bấm "Đã hiểu"
  /// (hoặc khi đã xem từ trước), để gọi tiếp việc chính sau đó.
  static Future<void> showOnce(
    BuildContext context, {
    required String id,
    required IconData icon,
    required String title,
    required List<TipStep> steps,
  }) async {
    if (_showing) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('$_prefix$id') ?? false) return;
    if (!context.mounted) return;
    _showing = true;
    // Đánh dấu đã xem ngay, kể cả khi người dùng vuốt tắt.
    await prefs.setBool('$_prefix$id', true);
    if (!context.mounted) {
      await prefs.remove('$_prefix$id');
      _showing = false;
      return;
    }
    try {
      await showModalBottomSheet<void>(
        context: context,
        backgroundColor: AppColors.surface,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        builder: (_) => _TipSheet(icon: icon, title: title, steps: steps),
      );
    } finally {
      _showing = false;
    }
  }
}

class _TipSheet extends StatelessWidget {
  const _TipSheet(
      {required this.icon, required this.title, required this.steps});
  final IconData icon;
  final String title;
  final List<TipStep> steps;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.primary,
            child: Icon(icon, size: 32, color: AppColors.onPrimary),
          ),
          const SizedBox(height: 14),
          Text(title,
              textAlign: TextAlign.center, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 16),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(steps[i].icon, color: AppColors.primary, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('${i + 1}. ${steps[i].text}',
                      style: AppTextStyles.body),
                ),
              ]),
            ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
              ),
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.tipGotIt,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Các hướng dẫn của từng tính năng (gọi `await` rồi làm việc chính).
class AppTips {
  AppTips._();

  static Future<void> single(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'single',
        icon: Icons.camera_alt_rounded,
        title: l.tipSingleTitle,
        steps: [
          TipStep(Icons.light_mode_outlined, l.tipSingle1),
          TipStep(Icons.crop_free, l.tipSingle2),
          TipStep(Icons.picture_as_pdf_outlined, l.tipSingle3),
        ]);
  }

  static Future<void> batch(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'batch',
        icon: Icons.burst_mode_rounded,
        title: l.tipBatchTitle,
        steps: [
          TipStep(Icons.photo_camera_back_outlined, l.tipBatch1),
          TipStep(Icons.swap_vert, l.tipBatch2),
          TipStep(Icons.picture_as_pdf_outlined, l.tipBatch3),
        ]);
  }

  static Future<void> gallery(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'gallery',
        icon: Icons.folder_rounded,
        title: l.tipGalleryTitle,
        steps: [
          TipStep(Icons.photo_library_outlined, l.tipGallery1),
          TipStep(Icons.tune, l.tipGallery2),
          TipStep(Icons.picture_as_pdf_outlined, l.tipGallery3),
        ]);
  }

  static Future<void> aiClean(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'ai_clean',
        icon: Icons.auto_fix_high_rounded,
        title: l.tipAiCleanTitle,
        steps: [
          TipStep(Icons.photo_library_outlined, l.tipAiClean1),
          TipStep(Icons.auto_fix_high_rounded, l.tipAiClean2),
          TipStep(Icons.phone_android, l.tipAiClean3),
        ]);
  }

  static Future<void> review(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'review',
        icon: Icons.view_agenda_outlined,
        title: l.tipReviewTitle,
        steps: [
          TipStep(Icons.drag_handle, l.tipReview1),
          TipStep(Icons.tune, l.tipReview2),
          TipStep(Icons.content_cut, l.tipReview3),
        ]);
  }

  static Future<void> editor(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'editor',
        icon: Icons.tune,
        title: l.tipEditorTitle,
        steps: [
          TipStep(Icons.filter_vintage_outlined, l.tipEditor1),
          TipStep(Icons.rotate_right, l.tipEditor2),
          TipStep(Icons.check_circle_outline, l.tipEditor3),
        ]);
  }

  static Future<void> crop(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'crop',
        icon: Icons.crop,
        title: l.tipCropTitle,
        steps: [
          TipStep(Icons.open_with, l.tipCrop1),
          TipStep(Icons.zoom_in, l.tipCrop2),
          TipStep(Icons.check_circle_outline, l.tipCrop3),
        ]);
  }

  static Future<void> enhance(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'enhance',
        icon: Icons.filter_vintage_outlined,
        title: l.tipEnhanceTitle,
        steps: [
          TipStep(Icons.swipe, l.tipEnhance1),
          TipStep(Icons.text_fields, l.tipEnhance2),
          TipStep(Icons.draw_outlined, l.tipEnhance3),
        ]);
  }

  static Future<void> export(BuildContext c) {
    final l = AppLocalizations.of(c);
    return FeatureTips.showOnce(c,
        id: 'export',
        icon: Icons.ios_share,
        title: l.tipExportTitle,
        steps: [
          TipStep(Icons.compress, l.tipExport1),
          TipStep(Icons.straighten, l.tipExport2),
          TipStep(Icons.share_outlined, l.tipExport3),
        ]);
  }
}
