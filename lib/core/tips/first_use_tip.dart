import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';

/// Mã các gợi ý lần đầu; mỗi mã chỉ hiện một lần cho đến khi người dùng đặt lại.
enum TipId { batch, gallery, aiClean, review, editor }

/// Trạng thái "đã xem" của từng gợi ý, lưu trong SharedPreferences.
abstract final class FirstUseTips {
  static String _key(TipId id) => 'tip_seen_${id.name}';

  static bool seen(SharedPreferences prefs, TipId id) =>
      prefs.getBool(_key(id)) ?? false;

  static Future<void> markSeen(SharedPreferences prefs, TipId id) =>
      prefs.setBool(_key(id), true);

  /// Cho mọi gợi ý hiện lại (nút "Xem lại hướng dẫn" trong Cài đặt).
  static Future<void> reset(SharedPreferences prefs) async {
    for (final id in TipId.values) {
      await prefs.remove(_key(id));
    }
  }
}

class _TipContent {
  const _TipContent(this.icon, this.title, this.body, this.steps);
  final IconData icon;
  final String title;
  final String body;
  final List<String> steps;
}

_TipContent _contentOf(TipId id, AppLocalizations l) => switch (id) {
      TipId.batch => _TipContent(Icons.burst_mode_rounded, l.tipBatchTitle,
          l.tipBatchBody, [l.tipBatchStep1, l.tipBatchStep2, l.tipBatchStep3]),
      TipId.gallery => _TipContent(
          Icons.photo_library_rounded, l.tipGalleryTitle, l.tipGalleryBody, []),
      TipId.aiClean => _TipContent(
          Icons.auto_fix_high_rounded, l.tipAiCleanTitle, l.tipAiCleanBody, []),
      TipId.review => _TipContent(
            Icons.tune_rounded, l.tipReviewTitle, l.tipReviewBody, [
          l.tipReviewStep1,
          l.tipReviewStep2,
          l.tipReviewStep3,
          l.tipReviewStep4
        ]),
      TipId.editor => _TipContent(
          Icons.crop_rotate_rounded, l.tipEditorTitle, l.tipEditorBody, []),
    };

/// Hiện gợi ý [id] nếu đây là lần đầu; trả về khi người dùng đóng (hoặc ngay
/// nếu đã xem). Đánh dấu đã xem ngay khi hiện để không lặp lại nếu app bị tắt.
Future<void> showFirstUseTip(BuildContext context, TipId id) async {
  final prefs = await SharedPreferences.getInstance();
  if (FirstUseTips.seen(prefs, id) || !context.mounted) return;
  await FirstUseTips.markSeen(prefs, id);
  if (!context.mounted) return;
  final content = _contentOf(id, AppLocalizations.of(context));
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (_) => FirstUseTipSheet(
      icon: content.icon,
      title: content.title,
      body: content.body,
      steps: content.steps,
    ),
  );
}

/// Nội dung tờ gợi ý: biểu tượng bật lên, các bước hiện lần lượt.
class FirstUseTipSheet extends StatefulWidget {
  const FirstUseTipSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.steps = const [],
  });
  final IconData icon;
  final String title;
  final String body;
  final List<String> steps;

  @override
  State<FirstUseTipSheet> createState() => _FirstUseTipSheetState();
}

class _FirstUseTipSheetState extends State<FirstUseTipSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600 + 150 * widget.steps.length))
    ..forward();

  @override
  void initState() {
    super.initState();
    HapticFeedback.lightImpact();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Animation<double> _interval(double a, double b) => CurvedAnimation(
      parent: _c, curve: Interval(a, b, curve: Curves.easeOutCubic));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pop = CurvedAnimation(
        parent: _c, curve: const Interval(0, 0.5, curve: Curves.elasticOut));
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ScaleTransition(
              scale: pop,
              child: Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
                child: Icon(widget.icon, size: 36, color: AppColors.onPrimary),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text(widget.body,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 15, height: 1.4, color: AppColors.textSecondary)),
            if (widget.steps.isNotEmpty) const SizedBox(height: 16),
            for (var i = 0; i < widget.steps.length; i++)
              _Step(
                n: i + 1,
                text: widget.steps[i],
                anim: _interval(0.3 + 0.7 * i / widget.steps.length,
                    0.5 + 0.5 * (i + 1) / widget.steps.length),
              ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26))),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.tipGotIt,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.n, required this.text, required this.anim});
  final int n;
  final String text;
  final Animation<double> anim;

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.4), end: Offset.zero)
              .animate(anim),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 1.5)),
                child: Text('$n',
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 13)),
              ),
              const SizedBox(width: 12),
              Expanded(
                  child: Text(text,
                      style: const TextStyle(
                          fontSize: 14.5, color: AppColors.textPrimary))),
            ]),
          ),
        ),
      );
}
