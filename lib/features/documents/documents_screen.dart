// lib/features/documents/documents_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/points_badge.dart';
import '../scan/document_detector.dart';
import 'documents_provider.dart';
import 'widgets/document_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docsAsync = ref.watch(documentsProvider);
    final docs = docsAsync.value ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: const Row(children: [
          Icon(Icons.picture_as_pdf, color: Color(0xFF14B8A6)),
          SizedBox(width: 8),
          Text('PDF Scanner', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        ]),
        actions: [
          const PointsBadge(),
          const SizedBox(width: 8),
          // Search & notifications are Phase 2 features — the icons are hidden
          // until wired so they don't present a dead, non-functional affordance.
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => context.push(Routes.settings),
          ),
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
        if (!ref.watch(isProProvider)) const _NativeAdCard(),
        const SizedBox(height: 16),
        // Recent docs
        Text(AppLocalizations.of(context).recentDocs,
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
  Future<void> _startBatch(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).scanFailed;
    try {
      final pages = await DocumentDetector.scanBatch();
      if (pages.isNotEmpty && context.mounted) {
        context.push(Routes.batchReview, extra: pages);
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rc = ref.watch(remoteConfigProvider);
    final l10n = AppLocalizations.of(context);
    final children = <Widget>[
      _ActionCard(label: l10n.scanSingle, icon: Icons.camera_alt_rounded,
        color: const Color(0xFF14B8A6), onTap: () => context.push(Routes.scan)),
      if (rc.enableBatchScan)
        _ActionCard(label: l10n.scanBatch, icon: Icons.burst_mode_rounded,
          color: const Color(0xFF0F766E), onTap: () => _startBatch(context)),
      _ActionCard(label: 'Gallery', icon: Icons.folder_rounded,
        color: const Color(0xFF6366F1), onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Gallery coming soon')),
          );
        }),
      _ActionCard(label: 'AI Clean', icon: Icons.auto_fix_high_rounded,
        color: const Color(0xFFF59E0B), onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('AI Clean coming soon')),
          );
        }),
    ];
    if (children.length.isOdd) children.add(const SizedBox.shrink());
    return GridView.count(
      crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.6,
      children: children,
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
    final l10n = AppLocalizations.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(l10n.earnFree,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _EarnCard(
          icon: '📺', label: l10n.watchAd, points: l10n.earnShortAdSubtitle(rc.shortAdReward),
          onTap: () async {
            final ads = ref.read(adsServiceProvider);
            final pts = ref.read(pointsProvider.notifier);
            await ads.showRewardedAd(onEarned: (p) => pts.addPoints(p));
          },
        )),
        const SizedBox(width: 12),
        Expanded(child: _EarnCard(
          icon: '🎬', label: l10n.watchClip, points: l10n.earnClipSubtitle(rc.clipAdReward),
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
  const _NativeAdCard();

  @override
  Widget build(BuildContext context) => Container(
    height: 80,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE5E7EB)),
    ),
    child: Stack(children: [
      Center(child: Text(AppLocalizations.of(context).adLoading, style: const TextStyle(color: Color(0xFF9CA3AF)))),
      Positioned(top: 6, right: 8,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(4)),
          child: Text(AppLocalizations.of(context).sponsored, style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
        )),
    ]),
  );
}
