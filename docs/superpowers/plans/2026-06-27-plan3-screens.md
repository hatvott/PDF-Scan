# Screens Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build/update all 14 app screens per UXUI-RQ specs: Onboarding (3 slides), Home, Earn Points, Export PDF, Export Success, Settings, Pro Screen, AI Clean Screen, and LanguageSelectScreen.

**Architecture:** Each screen is a `ConsumerWidget` or `ConsumerStatefulWidget`. All screens read from `core_providers.dart` — no provider defined inside screen files. Navigation via GoRouter named routes. Platform-adaptive widgets per `PLATFORM_GUIDE.md`.

**Tech Stack:** Flutter, Riverpod 2.x, go_router, google_mobile_ads, flutter_localizations

**Depends on:** Plan 1 (core services + providers), Plan 2 (camera + crop routes)

---

## File Map

### New files
- `lib/features/onboarding/language_select_screen.dart`
- `lib/features/onboarding/onboarding_screen.dart` (full rewrite)
- `lib/features/earn/earn_points_screen.dart`
- `lib/features/scan/ai_clean_screen.dart`
- `lib/features/premium/pro_screen.dart` (replaces remove_ads_screen.dart)

### Modified files
- `lib/features/documents/documents_screen.dart` — home screen rebuild (action grid, earn section, PointsBadge, native ad)
- `lib/features/export/export_screen.dart` — add cost preview strip
- `lib/features/export/export_provider.dart` — add points deduction on export
- `lib/features/settings/settings_screen.dart` — add language row, auto-approve delay, output quality
- `lib/core/router/app_router.dart` — add /language-select, /earn-points, /ai-clean, /pro routes
- `lib/core/widgets/points_badge.dart` — shared badge widget for app bars

---

## Task 1: PointsBadge Widget

**Files:**
- Create: `lib/core/widgets/points_badge.dart`

- [ ] **Step 1: Create PointsBadge**

```dart
// lib/core/widgets/points_badge.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/core_providers.dart';

class PointsBadge extends ConsumerWidget {
  const PointsBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);
    final isLow = points < rc.lowThreshold;
    final isPro = ref.watch(isProProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isPro
          ? const Color(0xFF7C3AED)
          : (isLow ? const Color(0xFFF59E0B) : const Color(0xFF14B8A6)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        isPro ? '∞ Pro' : '$points đ',
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/widgets/points_badge.dart
git commit -m "feat(widgets): add PointsBadge — shows points or Pro badge, amber when low"
```

---

## Task 2: LanguageSelectScreen

**Files:**
- Create: `lib/features/onboarding/language_select_screen.dart`

- [ ] **Step 1: Create LanguageSelectScreen**

```dart
// lib/features/onboarding/language_select_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/services/language_service.dart';

const _languageNames = {
  'vi': 'Tiếng Việt', 'en': 'English', 'zh': '中文 (简体)',
  'ja': '日本語', 'ko': '한국어', 'es': 'Español',
  'fr': 'Français', 'de': 'Deutsch', 'pt': 'Português',
  'ru': 'Русский', 'id': 'Indonesia', 'th': 'ภาษาไทย',
  'ar': 'العربية', 'hi': 'हिन्दी', 'it': 'Italiano',
  'tr': 'Türkçe', 'nl': 'Nederlands',
};

const _languageFlags = {
  'vi': '🇻🇳', 'en': '🇺🇸', 'zh': '🇨🇳', 'ja': '🇯🇵', 'ko': '🇰🇷',
  'es': '🇪🇸', 'fr': '🇫🇷', 'de': '🇩🇪', 'pt': '🇧🇷', 'ru': '🇷🇺',
  'id': '🇮🇩', 'th': '🇹🇭', 'ar': '🇸🇦', 'hi': '🇮🇳', 'it': '🇮🇹',
  'tr': '🇹🇷', 'nl': '🇳🇱',
};

class LanguageSelectScreen extends ConsumerStatefulWidget {
  const LanguageSelectScreen({super.key});
  @override ConsumerState<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends ConsumerState<LanguageSelectScreen> {
  String _search = '';
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = ref.read(localeProvider).languageCode;
  }

  List<Locale> get _filtered => kSupportedLocales
    .where((l) => _languageNames[l.languageCode]!
      .toLowerCase().contains(_search.toLowerCase()))
    .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: const Text('Chọn ngôn ngữ', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20)),
        automaticallyImplyLeading: false,
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Tìm ngôn ngữ...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true, fillColor: Colors.white,
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final locale = _filtered[i];
              final code = locale.languageCode;
              final isSelected = code == _selected;
              return ListTile(
                leading: Text(_languageFlags[code] ?? '🌐', style: const TextStyle(fontSize: 24)),
                title: Text(_languageNames[code] ?? code,
                  style: TextStyle(fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal)),
                trailing: isSelected ? const Icon(Icons.check_circle, color: Color(0xFF14B8A6)) : null,
                onTap: () => setState(() => _selected = code),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF14B8A6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: () async {
                await ref.read(localeProvider.notifier).setLocale(Locale(_selected));
                if (!context.mounted) return;
                context.go(Routes.onboarding);
              },
              child: const Text('Tiếp tục', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/onboarding/language_select_screen.dart
git commit -m "feat(i18n): add LanguageSelectScreen — 17 locales, search, device-locale pre-select"
```

---

## Task 3: Onboarding Screen (3 slides + ads)

**Files:**
- Create: `lib/features/onboarding/onboarding_screen.dart` (full rewrite)

- [ ] **Step 1: Rewrite OnboardingScreen**

```dart
// lib/features/onboarding/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _page = 0;

  final _slides = const [
    _SlideData(
      title: 'Scan siêu nhanh',
      body: 'Camera tự nhận dạng tài liệu, chụp 1 chạm là xong.',
      icon: Icons.document_scanner_rounded,
      dark: false,
    ),
    _SlideData(
      title: 'Làm đẹp ngay lập tức',
      body: 'AI tự động làm sắc nét, lọc màu, cho ra PDF hoàn hảo.',
      icon: Icons.auto_fix_high_rounded,
      dark: false,
    ),
    _SlideData(
      title: 'Miễn phí vĩnh viễn',
      body: 'Không subscription. Không watermark. Tài liệu luôn trên máy bạn.',
      icon: Icons.verified_rounded,
      dark: true,
    ),
  ];

  Future<void> _finish() async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool('first_launch', false);
    if (!mounted) return;
    context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        PageView.builder(
          controller: _pageCtrl,
          itemCount: _slides.length,
          onPageChanged: (i) => setState(() => _page = i),
          itemBuilder: (_, i) => _SlidePage(
            data: _slides[i],
            onWatchClip: i == 2 ? () async {
              final ads = ref.read(adsServiceProvider);
              final points = ref.read(pointsProvider.notifier);
              await ads.showClipAd(onEarned: (p) => points.addPoints(p));
            } : null,
          ),
        ),
        // Skip button
        if (_page < 2)
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 16,
            child: TextButton(
              onPressed: _finish,
              child: const Text('Bỏ qua', style: TextStyle(color: Colors.grey)),
            ),
          ),
        // Dots + CTA
        Positioned(
          bottom: MediaQuery.of(context).padding.bottom + 24,
          left: 0, right: 0,
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) =>
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == _page ? 28 : 8, height: 8,
                decoration: BoxDecoration(
                  color: i == _page ? const Color(0xFF14B8A6) : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            )),
            if (_page == 2) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity, height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF14B8A6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                    ),
                    onPressed: _finish,
                    child: const Text('Bắt đầu', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ],
          ]),
        ),
      ]),
    );
  }
}

class _SlideData {
  final String title, body;
  final IconData icon;
  final bool dark;
  const _SlideData({required this.title, required this.body, required this.icon, required this.dark});
}

class _SlidePage extends StatelessWidget {
  final _SlideData data;
  final VoidCallback? onWatchClip;
  const _SlidePage({required this.data, this.onWatchClip});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: data.dark ? const Color(0xFF0F1117) : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(data.icon, size: 80, color: const Color(0xFF14B8A6)),
        const SizedBox(height: 32),
        Text(data.title,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
            color: data.dark ? Colors.white : const Color(0xFF111827)),
          textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Text(data.body,
          style: TextStyle(fontSize: 16, color: data.dark ? Colors.white70 : const Color(0xFF6B7280)),
          textAlign: TextAlign.center),
        if (onWatchClip != null) ...[
          const SizedBox(height: 32),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF14B8A6)),
              foregroundColor: const Color(0xFF14B8A6),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
            ),
            onPressed: onWatchClip,
            icon: const Icon(Icons.play_circle_outline),
            label: const Text('Xem clip nhận +30 điểm', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ]),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/onboarding/onboarding_screen.dart
git commit -m "feat(onboarding): rewrite 3-slide onboarding with earn CTA on slide 3, dot pagination"
```

---

## Task 4: Home Screen Rebuild

**Files:**
- Modify: `lib/features/documents/documents_screen.dart`

- [ ] **Step 1: Rewrite HomeScreen with action grid + earn section**

```dart
// lib/features/documents/documents_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/points_badge.dart';
import 'documents_provider.dart';
import 'widgets/document_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(documentsProvider);
    final rc = ref.watch(remoteConfigProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: Row(children: [
          const Icon(Icons.picture_as_pdf, color: Color(0xFF14B8A6)),
          const SizedBox(width: 8),
          const Text('PDF Scanner', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        ]),
        actions: const [
          PointsBadge(),
          SizedBox(width: 8),
          Icon(Icons.search_rounded),
          SizedBox(width: 8),
          Icon(Icons.notifications_none_rounded),
          SizedBox(width: 8),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Action grid
        _ActionGrid(),
        const SizedBox(height: 24),
        // Earn section
        _EarnSection(),
        const SizedBox(height: 16),
        // Native ad card placeholder
        if (!ref.watch(isProProvider)) _NativeAdCard(),
        const SizedBox(height: 16),
        // Recent docs
        Text('Tài liệu gần đây',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
        const SizedBox(height: 12),
        ...docs.map((doc) => DocumentCard(document: doc)),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.scan),
        backgroundColor: const Color(0xFF14B8A6),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.document_scanner_rounded),
        label: const Text('Scan', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _ActionGrid extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rc = ref.watch(remoteConfigProvider);
    return GridView.count(
      crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.6,
      children: [
        _ActionCard(label: 'Scan đơn', icon: Icons.camera_alt_rounded,
          color: const Color(0xFF14B8A6), onTap: () => context.push(Routes.scan)),
        if (rc.enableBatchScan)
          _ActionCard(label: 'Scan lô', icon: Icons.burst_mode_rounded,
            color: const Color(0xFF0F766E), onTap: () => context.push(Routes.batchScan)),
        _ActionCard(label: 'Thư viện', icon: Icons.folder_rounded,
          color: const Color(0xFF6366F1), onTap: () {}),
        _ActionCard(label: 'Làm đẹp AI', icon: Icons.auto_fix_high_rounded,
          color: const Color(0xFFF59E0B), onTap: () {}),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ActionCard({required this.label, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: color,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: Colors.white, size: 28),
          const Spacer(),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
        ]),
      ),
    ),
  );
}

class _EarnSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rc = ref.watch(remoteConfigProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Nạp điểm miễn phí',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _EarnCard(
          icon: '📺', label: 'Xem quảng cáo', points: '+${rc.shortAdReward} điểm',
          onTap: () async {
            final ads = ref.read(adsServiceProvider);
            final pts = ref.read(pointsProvider.notifier);
            await ads.showRewardedAd(onEarned: (p) => pts.addPoints(p));
          },
        )),
        const SizedBox(width: 12),
        Expanded(child: _EarnCard(
          icon: '🎬', label: 'Xem video clip', points: '+${rc.clipAdReward} điểm',
          onTap: () async {
            final ads = ref.read(adsServiceProvider);
            final pts = ref.read(pointsProvider.notifier);
            await ads.showClipAd(onEarned: (p) => pts.addPoints(p));
          },
        )),
      ]),
    ]);
  }
}

class _EarnCard extends StatelessWidget {
  final String icon, label, points;
  final VoidCallback onTap;
  const _EarnCard({required this.icon, required this.label, required this.points, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    elevation: 0,
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            Text(points, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF14B8A6))),
          ])),
        ]),
      ),
    ),
  );
}

class _NativeAdCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 80,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE5E7EB)),
    ),
    child: Stack(children: [
      const Center(child: Text('Quảng cáo đang tải...', style: TextStyle(color: Color(0xFF9CA3AF)))),
      Positioned(top: 6, right: 8,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(4)),
          child: const Text('Được tài trợ', style: TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
        )),
    ]),
  );
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/documents/documents_screen.dart
git commit -m "feat(home): rebuild HomeScreen — action grid, earn section, PointsBadge, native ad card"
```

---

## Task 5: Earn Points Screen

**Files:**
- Create: `lib/features/earn/earn_points_screen.dart`

- [ ] **Step 1: Create EarnPointsScreen**

```dart
// lib/features/earn/earn_points_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';

class EarnPointsScreen extends ConsumerWidget {
  const EarnPointsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: const Text('Nạp điểm', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          // Balance card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF14B8A6), Color(0xFF0F766E)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              const Text('Số điểm hiện tại', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 8),
              Text('$points', style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w800)),
              const Text('điểm', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 32),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Cách kiếm điểm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 16),
          // Short ad card
          _EarnOptionCard(
            icon: '📺',
            title: 'Xem quảng cáo ngắn (~30 giây)',
            subtitle: '+${rc.shortAdReward} điểm mỗi lần',
            buttonLabel: 'Xem ngay',
            onTap: () async {
              final ads = ref.read(adsServiceProvider);
              final pts = ref.read(pointsProvider.notifier);
              await ads.showRewardedAd(onEarned: (p) => pts.addPoints(p));
            },
          ),
          const SizedBox(height: 12),
          // Video clip card
          _EarnOptionCard(
            icon: '🎬',
            title: 'Xem video clip (~60 giây)',
            subtitle: '+${rc.clipAdReward} điểm mỗi lần',
            buttonLabel: 'Xem clip',
            onTap: () async {
              final ads = ref.read(adsServiceProvider);
              final pts = ref.read(pointsProvider.notifier);
              await ads.showClipAd(onEarned: (p) => pts.addPoints(p));
            },
          ),
          const Spacer(),
          // Pro upsell
          GestureDetector(
            onTap: () => context.push('/pro'),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F3FF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF7C3AED).withOpacity(0.3)),
              ),
              child: Row(children: [
                const Text('⚡', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Nâng cấp Pro', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
                  Text('Điểm vô hạn + bỏ quảng cáo', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                ])),
                const Icon(Icons.chevron_right, color: Color(0xFF7C3AED)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _EarnOptionCard extends StatelessWidget {
  final String icon, title, subtitle, buttonLabel;
  final VoidCallback onTap;
  const _EarnOptionCard({required this.icon, required this.title, required this.subtitle,
    required this.buttonLabel, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Text(icon, style: const TextStyle(fontSize: 32)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        Text(subtitle, style: const TextStyle(color: Color(0xFF14B8A6), fontSize: 13, fontWeight: FontWeight.w700)),
      ])),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14B8A6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
        onPressed: onTap,
        child: Text(buttonLabel, style: const TextStyle(fontSize: 12)),
      ),
    ]),
  );
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/earn/earn_points_screen.dart
git commit -m "feat(earn): add EarnPointsScreen — balance card, short ad, video clip, Pro upsell"
```

---

## Task 6: Export PDF + Export Success (Update)

**Files:**
- Modify: `lib/features/export/export_screen.dart`
- Modify: `lib/features/export/export_provider.dart`

- [ ] **Step 1: Add cost preview to ExportScreen**

In `lib/features/export/export_screen.dart`, add a cost preview strip above the export button:

```dart
// Add this widget inside ExportScreen's build method, above the export button:
Consumer(builder: (context, ref, _) {
  final pageCount = pages.length; // pages passed as extra
  final rc = ref.watch(remoteConfigProvider);
  final points = ref.watch(pointsProvider);
  final cost = pageCount * rc.pageCost;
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
      '$pageCount trang · −${cost}đ · Còn ${remaining < 0 ? 0 : remaining}đ',
      style: TextStyle(
        color: remaining < 0 ? const Color(0xFFDC2626) : const Color(0xFF065F46),
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    ),
  );
}),
```

- [ ] **Step 2: Update export_provider to deduct points**

In `lib/features/export/export_provider.dart`, find the export method and add points deduction before export:

```dart
// In the export() or handleExport() method, add before PDF generation:
final isPro = ref.read(isProProvider);
if (!isPro) {
  final canScan = ref.read(canScanProvider(pages.length));
  if (!canScan) {
    // Not enough points — navigate to earn screen
    return ExportResult.insufficientPoints();
  }
  await ref.read(pointsProvider.notifier).deductForScan(pages.length);
}
```

- [ ] **Step 3: Add ExportSuccessScreen transaction card**

In `lib/features/export/export_screen.dart` (or a separate export_success_screen.dart), add the transaction card on success:

```dart
// ExportSuccessScreen or success section:
class _TransactionCard extends ConsumerWidget {
  final int pagesScanned;
  const _TransactionCard({required this.pagesScanned});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
        const Row(children: [
          Icon(Icons.check_circle, color: Color(0xFF10B981)),
          SizedBox(width: 8),
          Text('PDF xuất thành công!', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF065F46))),
        ]),
        const SizedBox(height: 8),
        const Text('✅ Không có watermark', style: TextStyle(color: Color(0xFF065F46), fontSize: 13)),
        if (!isPro) ...[
          const Divider(color: Color(0xFF6EE7B7), height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Đã dùng: −${cost}đ', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
            Text('Còn lại: ${points}đ', style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF065F46), fontSize: 13)),
          ]),
        ],
      ]),
    );
  }
}
```

- [ ] **Step 4: Commit**

```bash
git add lib/features/export/
git commit -m "feat(export): add cost preview strip + points deduction on export + transaction card"
```

---

## Task 7: Settings Screen Update

**Files:**
- Modify: `lib/features/settings/settings_screen.dart`

- [ ] **Step 1: Add language, auto-approve delay, output quality rows**

```dart
// lib/features/settings/settings_screen.dart
// Add these three settings rows to the existing ListView:

// 1. Language row
ListTile(
  leading: const Icon(Icons.language),
  title: const Text('Ngôn ngữ / Language'),
  trailing: Consumer(builder: (_, ref, __) {
    final locale = ref.watch(localeProvider);
    return Text(locale.languageCode.toUpperCase(),
      style: const TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w600));
  }),
  onTap: () => context.push(Routes.languageSelect),
),

// 2. Auto-approve delay (for batch scan)
Consumer(builder: (_, ref, __) {
  final settings = ref.watch(settingsProvider);
  final box = ref.read(settingsBoxProvider);
  return ListTile(
    leading: const Icon(Icons.timer_outlined),
    title: const Text('Tự động duyệt ảnh'),
    subtitle: const Text('Thời gian chờ trước khi tự duyệt'),
    trailing: SegmentedButton<int>(
      segments: const [
        ButtonSegment(value: 3, label: Text('3s')),
        ButtonSegment(value: 4, label: Text('4s')),
        ButtonSegment(value: 5, label: Text('5s')),
      ],
      selected: {settings.autoApproveDelaySeconds},
      onSelectionChanged: (s) async {
        settings.autoApproveDelaySeconds = s.first;
        await settings.save();
      },
    ),
  );
}),

// 3. Output quality
Consumer(builder: (_, ref, __) {
  final settings = ref.watch(settingsProvider);
  return ListTile(
    leading: const Icon(Icons.high_quality_outlined),
    title: const Text('Chất lượng PDF'),
    trailing: DropdownButton<String>(
      value: settings.outputQuality,
      underline: const SizedBox.shrink(),
      items: const [
        DropdownMenuItem(value: 'compact', child: Text('Nhỏ gọn')),
        DropdownMenuItem(value: 'balanced', child: Text('Cân bằng')),
        DropdownMenuItem(value: 'best', child: Text('Cao nhất')),
      ],
      onChanged: (v) async {
        if (v == null) return;
        settings.outputQuality = v;
        await settings.save();
      },
    ),
  );
}),
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/settings/settings_screen.dart
git commit -m "feat(settings): add language row, auto-approve delay, output quality segmented controls"
```

---

## Task 8: Pro Screen (replaces Remove Ads)

**Files:**
- Create: `lib/features/premium/pro_screen.dart`

- [ ] **Step 1: Create ProScreen**

```dart
// lib/features/premium/pro_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';

class ProScreen extends ConsumerWidget {
  const ProScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPro = ref.watch(isProProvider);
    final purchase = ref.read(purchaseServiceProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const Text('⚡', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text('Nâng cấp Pro',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF7C3AED))),
          const SizedBox(height: 8),
          const Text('Mua một lần, dùng mãi mãi.',
            style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)), textAlign: TextAlign.center),
          const SizedBox(height: 32),
          _FeatureRow(icon: '🚫', text: 'Xóa toàn bộ quảng cáo'),
          _FeatureRow(icon: '∞', text: 'Điểm vô hạn — scan không giới hạn'),
          _FeatureRow(icon: '⚡', text: 'Tất cả tính năng hiện tại và tương lai'),
          const Spacer(),
          if (isPro)
            Container(
              width: double.infinity, padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFF5F3FF), borderRadius: BorderRadius.circular(12)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.verified, color: Color(0xFF7C3AED)),
                SizedBox(width: 8),
                Text('Bạn đang dùng Pro!', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
              ]),
            )
          else ...[
            SizedBox(
              width: double.infinity, height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                ),
                onPressed: () => purchase.purchasePro(),
                child: const Text('Nâng cấp Pro — \$2.99', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => purchase.restorePurchases(),
              child: const Text('Khôi phục giao dịch', style: TextStyle(color: Color(0xFF6B7280))),
            ),
          ],
          const SizedBox(height: 8),
          const Text('Không có trial ẩn. Không tự động gia hạn.',
            style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String icon, text;
  const _FeatureRow({required this.icon, required this.text});
  @override Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(children: [
      Text(icon, style: const TextStyle(fontSize: 20)),
      const SizedBox(width: 16),
      Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
    ]),
  );
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/premium/pro_screen.dart
git commit -m "feat(premium): add ProScreen — remove ads + unlimited coins, no dark patterns"
```

---

## Task 9: AI Clean Screen

**Files:**
- Create: `lib/features/scan/ai_clean_screen.dart`

- [ ] **Step 1: Create AiCleanScreen**

```dart
// lib/features/scan/ai_clean_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class AiCleanScreen extends ConsumerStatefulWidget {
  const AiCleanScreen({super.key, required this.imagePaths});
  final List<String> imagePaths;
  @override ConsumerState<AiCleanScreen> createState() => _AiCleanScreenState();
}

class _AiCleanScreenState extends ConsumerState<AiCleanScreen> {
  bool _showBefore = true; // toggle for before/after slider
  bool _processing = false;
  List<String> _processedPaths = [];

  @override
  void initState() {
    super.initState();
    _processedPaths = List.from(widget.imagePaths);
    _runEnhancement();
  }

  Future<void> _runEnhancement() async {
    setState(() => _processing = true);
    final enhance = ref.read(enhanceServiceProvider);
    final results = <String>[];
    for (final path in widget.imagePaths) {
      final bytes = await File(path).readAsBytes();
      final enhanced = await enhance.apply(bytes, EnhanceFilter.auto);
      final out = path.replaceAll('.jpg', '_clean.jpg');
      await File(out).writeAsBytes(enhanced);
      results.add(out);
    }
    if (mounted) setState(() { _processedPaths = results; _processing = false; });
  }

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    if (!rc.enableAiClean) {
      // Feature flag off — skip to review
      WidgetsBinding.instance.addPostFrameCallback((_) =>
        context.push(Routes.review, extra: widget.imagePaths));
      return const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black, foregroundColor: Colors.white,
        title: const Text('AI Làm sạch', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: _processing ? null : () =>
              context.push(Routes.review, extra: _processedPaths),
            child: const Text('Dùng', style: TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: _processing
        ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            CircularProgressIndicator(color: Color(0xFF14B8A6)),
            SizedBox(height: 16),
            Text('Đang xử lý...', style: TextStyle(color: Colors.white)),
          ]))
        : Column(children: [
          Expanded(child: GestureDetector(
            onTapDown: (_) => setState(() => _showBefore = true),
            onTapUp: (_) => setState(() => _showBefore = false),
            child: Stack(children: [
              Image.file(File(_processedPaths.first), fit: BoxFit.contain, width: double.infinity),
              if (_showBefore)
                Image.file(File(widget.imagePaths.first), fit: BoxFit.contain, width: double.infinity),
              Positioned(bottom: 16, left: 0, right: 0,
                child: Center(child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    _showBefore ? 'Trước' : 'Sau',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ))),
            ]),
          )),
          Padding(
            padding: const EdgeInsets.all(16),
            child: const Text('Giữ để xem ảnh gốc · Thả để xem kết quả',
              style: TextStyle(color: Colors.white54, fontSize: 12)),
          ),
        ]),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/scan/ai_clean_screen.dart
git commit -m "feat(scan): add AiCleanScreen — before/after toggle, EnhanceService.auto, Remote Config gate"
```

---

## Task 10: Update Router + Run All + Push

**Files:**
- Modify: `lib/core/router/app_router.dart`

- [ ] **Step 1: Add all new routes**

```dart
// lib/core/router/app_router.dart — add these routes:
GoRoute(path: '/language-select', name: 'languageSelect',
  builder: (_, __) => const LanguageSelectScreen()),
GoRoute(path: '/earn-points', name: 'earnPoints',
  builder: (_, __) => const EarnPointsScreen()),
GoRoute(path: '/ai-clean', name: 'aiClean',
  builder: (_, state) => AiCleanScreen(imagePaths: state.extra as List<String>)),
GoRoute(path: '/pro', name: 'pro',
  builder: (_, __) => const ProScreen()),
GoRoute(path: '/batch-scan', name: 'batchScan',
  builder: (_, __) => const BatchScanScreen()),
GoRoute(path: '/batch-review', name: 'batchReview',
  builder: (_, state) => BatchReviewScreen(pages: state.extra as List<String>)),
```

Also update the redirect for first launch:

```dart
// In GoRouter redirect:
redirect: (context, state) async {
  final prefs = await SharedPreferences.getInstance();
  final firstLaunch = prefs.getBool('first_launch') ?? true;
  if (firstLaunch && state.uri.path == '/') {
    return '/language-select';
  }
  return null;
},
```

- [ ] **Step 2: Add Routes constants**

```dart
// In app_router.dart or a separate Routes class:
abstract class Routes {
  static const home = '/';
  static const languageSelect = '/language-select';
  static const onboarding = '/onboarding';
  static const scan = '/scan';
  static const batchScan = '/batch-scan';
  static const crop = '/crop';
  static const enhance = '/enhance';
  static const aiClean = '/ai-clean';
  static const review = '/review';
  static const batchReview = '/batch-review';
  static const export_ = '/export';
  static const exportSuccess = '/export/success';
  static const earnPoints = '/earn-points';
  static const pro = '/pro';
  static const settings = '/settings';
  static const privacy = '/privacy';
}
```

- [ ] **Step 3: Flutter analyze**

```bash
flutter analyze
```

Expected: no errors.

- [ ] **Step 4: Build + deploy**

```bash
flutter build apk --debug && flutter install -d 24131JEGR10605
```

- [ ] **Step 5: Push**

```bash
git add lib/core/router/app_router.dart
git commit -m "feat(router): add all new routes — language-select, earn-points, ai-clean, pro, batch-*"
git push origin main
```
