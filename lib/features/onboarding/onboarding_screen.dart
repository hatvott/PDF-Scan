// lib/features/onboarding/onboarding_screen.dart
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';

/// Màn chào lần đầu: 3 trang có hình minh họa chuyển động (quét, làm sạch,
/// xuất PDF) để người dùng thấy ngay app làm gì trước khi bấm bất cứ nút nào.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _count = 3;
  final _pageCtrl = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    HapticFeedback.mediumImpact();
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool('first_launch', false);
    if (!mounted) return;
    context.go(Routes.home);
  }

  void _next() {
    if (_page == _count - 1) {
      _finish();
    } else {
      _pageCtrl.nextPage(
          duration: const Duration(milliseconds: 380),
          curve: Curves.easeOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final titles = [
      l10n.onboardingSlide1Title,
      l10n.onboardingSlide2Title,
      l10n.onboardingSlide3Title,
    ];
    final bodies = [
      l10n.onboardingSlide1Body,
      l10n.onboardingSlide2Body,
      l10n.onboardingSlide3Body,
    ];
    final top = MediaQuery.of(context).padding.top;
    final bottom = MediaQuery.of(context).padding.bottom;
    final last = _page == _count - 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(children: [
        const Positioned.fill(child: _Glow()),
        PageView.builder(
          controller: _pageCtrl,
          itemCount: _count,
          onPageChanged: (i) {
            HapticFeedback.selectionClick();
            setState(() => _page = i);
          },
          itemBuilder: (_, i) => _SlidePage(
            index: i,
            title: titles[i],
            body: bodies[i],
            tag: i == 0 ? l10n.onboardingWowTag : null,
            scanLabel: l10n.onboardingScanning,
            readyLabel: l10n.onboardingPdfReady,
          ),
        ),
        if (!last)
          Positioned(
            top: top + 8,
            right: 16,
            child: TextButton(
              onPressed: _finish,
              child: Text(l10n.skip,
                  style: const TextStyle(color: AppColors.textSecondary)),
            ),
          ),
        Positioned(
          bottom: bottom + 24,
          left: 0,
          right: 0,
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _count,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _page ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _page ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26)),
                  ),
                  onPressed: _next,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Text(last ? l10n.getStarted : '→',
                        key: ValueKey(last),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

/// Quầng sáng màu nhấn phía sau, thở chậm.
class _Glow extends StatefulWidget {
  const _Glow();
  @override
  State<_Glow> createState() => _GlowState();
}

class _GlowState extends State<_Glow> with SingleTickerProviderStateMixin {
  late final _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 4))
        ..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, __) => DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.45),
              radius: 0.9 + 0.1 * _c.value,
              colors: [
                AppColors.primary.withValues(alpha: 0.10 + 0.05 * _c.value),
                AppColors.background,
              ],
            ),
          ),
        ),
      );
}

class _SlidePage extends StatefulWidget {
  const _SlidePage({
    required this.index,
    required this.title,
    required this.body,
    required this.scanLabel,
    required this.readyLabel,
    this.tag,
  });
  final int index;
  final String title, body, scanLabel, readyLabel;
  final String? tag;
  @override
  State<_SlidePage> createState() => _SlidePageState();
}

class _SlidePageState extends State<_SlidePage> with TickerProviderStateMixin {
  // Vào cảnh một lần (chữ trượt lên) và vòng lặp 3 giây cho hình minh họa.
  late final _in = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 700))
    ..forward();
  late final _loop = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 3200))
    ..repeat();

  @override
  void dispose() {
    _in.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enter = CurvedAnimation(parent: _in, curve: Curves.easeOutCubic);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 0, 32, 150),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (widget.tag != null)
          FadeTransition(
            opacity: enter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primary, width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(widget.tag!,
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        ScaleTransition(
          scale: Tween(begin: 0.85, end: 1.0).animate(enter),
          child: FadeTransition(
            opacity: enter,
            child: SizedBox(
              width: 240,
              height: 280,
              child: AnimatedBuilder(
                animation: _loop,
                builder: (_, __) => switch (widget.index) {
                  0 => _ScanHero(t: _loop.value, label: widget.scanLabel),
                  1 => _CleanHero(t: _loop.value),
                  _ => _PdfHero(t: _loop.value, label: widget.readyLabel),
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        FadeTransition(
          opacity: enter,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, 0.25), end: Offset.zero)
                .animate(enter),
            child: Column(children: [
              Text(widget.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              Text(widget.body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: AppColors.textSecondary)),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Hình minh họa. Mỗi hình nhận t ∈ [0,1) của vòng lặp.
// ---------------------------------------------------------------------------

/// Tờ giấy với vài dòng chữ giả.
class _Paper extends StatelessWidget {
  const _Paper({this.tint = 0, this.stamp = false});
  final double tint; // 0 = sạch, 1 = ố và có bóng
  final bool stamp;
  @override
  Widget build(BuildContext context) {
    final bg =
        Color.lerp(const Color(0xFFFFFFFF), const Color(0xFFD9D2BE), tint)!;
    final ink =
        Color.lerp(const Color(0xFF2A3430), const Color(0xFF6B6A5E), tint)!;
    Widget line(double w) => Container(
        height: 7,
        width: w,
        margin: const EdgeInsets.only(bottom: 9),
        decoration: BoxDecoration(
            color: ink.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(3)));
    return Container(
      width: 170,
      height: 230,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
              color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 10))
        ],
      ),
      child: Stack(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          line(70),
          const SizedBox(height: 6),
          line(130),
          line(120),
          line(134),
          line(96),
          const SizedBox(height: 10),
          line(130),
          line(110),
          line(126),
        ]),
        if (stamp)
          Positioned(
            right: 0,
            bottom: 4,
            child: Transform.rotate(
              angle: -0.3,
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFFD9382F), width: 3)),
                child: const Icon(Icons.star_rounded,
                    color: Color(0xFFD9382F), size: 24),
              ),
            ),
          ),
      ]),
    );
  }
}

double _seg(double t, double a, double b) =>
    ((t - a) / (b - a)).clamp(0.0, 1.0);

/// Trang 1: bốn góc khớp vào tờ giấy, vạch quét chạy xuống, chớp màn hình.
class _ScanHero extends StatelessWidget {
  const _ScanHero({required this.t, required this.label});
  final double t;
  final String label;
  @override
  Widget build(BuildContext context) {
    final snap = Curves.easeOutBack.transform(_seg(t, 0.0, 0.3));
    final sweep = Curves.easeInOut.transform(_seg(t, 0.3, 0.8));
    final flash = (1 - _seg(t, 0.8, 0.95)) * (t >= 0.8 ? 1 : 0);
    final inset = -28 * (1 - snap); // góc bắt đầu ở ngoài rồi thu vào
    return Stack(alignment: Alignment.center, children: [
      const _Paper(),
      // Khung 4 góc.
      SizedBox(
        width: 170 - 2 * inset,
        height: 230 - 2 * inset,
        child: const CustomPaint(painter: _CornersPainter()),
      ),
      // Vạch quét.
      if (t >= 0.3 && t < 0.8)
        Positioned(
          top: 25 + sweep * 230,
          child: Container(
            width: 190,
            height: 3,
            decoration: BoxDecoration(
              color: AppColors.primary,
              boxShadow: [
                BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.8),
                    blurRadius: 14,
                    spreadRadius: 2)
              ],
            ),
          ),
        ),
      if (flash > 0)
        Positioned.fill(
            child: IgnorePointer(
                child: ColoredBox(
                    color: Colors.white.withValues(alpha: 0.5 * flash)))),
      Positioned(
        bottom: 0,
        child: _Chip(icon: Icons.center_focus_strong_rounded, text: label),
      ),
    ]);
  }
}

class _CornersPainter extends CustomPainter {
  const _CornersPainter();
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const l = 26.0;
    for (final (x, y, dx, dy) in [
      (0.0, 0.0, 1.0, 1.0),
      (s.width, 0.0, -1.0, 1.0),
      (0.0, s.height, 1.0, -1.0),
      (s.width, s.height, -1.0, -1.0),
    ]) {
      canvas.drawLine(Offset(x, y), Offset(x + dx * l, y), p);
      canvas.drawLine(Offset(x, y), Offset(x, y + dy * l), p);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

/// Trang 2: tờ giấy ố có bóng được quét sạch từ trái sang phải; con dấu đỏ
/// vẫn còn nguyên.
class _CleanHero extends StatelessWidget {
  const _CleanHero({required this.t});
  final double t;
  @override
  Widget build(BuildContext context) {
    final wipe = Curves.easeInOut.transform(_seg(t, 0.15, 0.75));
    final back = _seg(t, 0.92, 1.0); // về lại trạng thái bẩn để lặp
    final x = wipe * 170;
    return Stack(alignment: Alignment.center, children: [
      Opacity(opacity: 1 - back * 0, child: const _Paper(tint: 1, stamp: true)),
      // Phần đã sạch: cắt theo đường quét.
      ClipRect(
        clipper: _LeftClipper(back > 0 ? 0 : x),
        child: const _Paper(tint: 0, stamp: true),
      ),
      if (t > 0.15 && t < 0.78)
        Positioned(
          left: 35 + x - 2,
          child: Container(
            width: 4,
            height: 240,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.8),
                    blurRadius: 14,
                    spreadRadius: 1)
              ],
            ),
          ),
        ),
      Positioned(
        top: 0,
        right: 10,
        child: Transform.rotate(
          angle: t * 2 * math.pi,
          child: const Icon(Icons.auto_awesome,
              color: AppColors.primary, size: 36),
        ),
      ),
    ]);
  }
}

class _LeftClipper extends CustomClipper<Rect> {
  _LeftClipper(this.w);
  final double w;
  // Giấy rộng 170 nằm giữa khung 240: lề trái 35.
  @override
  Rect getClip(Size s) => Rect.fromLTWH(0, 0, 35 + w, s.height);
  @override
  bool shouldReclip(_LeftClipper o) => o.w != w;
}

/// Trang 3: trang PDF hiện dấu tick, vòng sóng lan ra, không watermark.
class _PdfHero extends StatelessWidget {
  const _PdfHero({required this.t, required this.label});
  final double t;
  final String label;
  @override
  Widget build(BuildContext context) {
    final pop = Curves.elasticOut.transform(_seg(t, 0.15, 0.55));
    final ring = _seg(t, 0.15, 0.8);
    return Stack(alignment: Alignment.center, children: [
      const _Paper(),
      Positioned(
        top: 8,
        left: 28,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
              color: const Color(0xFFD9382F),
              borderRadius: BorderRadius.circular(4)),
          child: const Text('PDF',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 12)),
        ),
      ),
      if (ring > 0 && ring < 1)
        Container(
          width: 70 + 150 * ring,
          height: 70 + 150 * ring,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.6 * (1 - ring)),
                width: 3),
          ),
        ),
      Transform.scale(
        scale: pop,
        child: Container(
          width: 76,
          height: 76,
          decoration: const BoxDecoration(
              color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded,
              size: 46, color: AppColors.onPrimary),
        ),
      ),
      Positioned(
        bottom: 0,
        child: _Chip(icon: Icons.verified_rounded, text: label),
      ),
    ]);
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(text,
              style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ]),
      );
}
