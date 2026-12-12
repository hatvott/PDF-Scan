// lib/features/documents/documents_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/config/sponsor_config.dart';
import '../premium/scan_gate.dart';
import '../sponsor/sponsor_card.dart';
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
        if (kSponsor != null) ...[
          const SizedBox(height: 16),
          const SponsorCard(),
        ],
        const SizedBox(height: 24),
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
  // Guards against a double tap opening the scanner twice.
  static bool _scanning = false;

  Future<void> _startBatch(BuildContext context, WidgetRef ref) async {
    if (_scanning) return;
    final budget = requestScanBudget(context, ref);
    if (budget == 0) return;
    _scanning = true;
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).scanFailed;
    try {
      final pages = await DocumentDetector.scanBatch(pageLimit: budget);
      if (pages.isNotEmpty && context.mounted) {
        context.push(Routes.batchReview, extra: pages);
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    } finally {
      _scanning = false;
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
          color: const Color(0xFF0F766E), onTap: () => _startBatch(context, ref)),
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
