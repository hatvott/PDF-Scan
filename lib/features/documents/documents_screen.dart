// lib/features/documents/documents_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/tips/feature_tip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../enhance/image_filters.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/settings/launch_prefs.dart';
import '../premium/scan_gate.dart';
import '../settings/launch_prefs_sheet.dart';
import '../../core/tips/first_use_tip.dart';
import '../scan/document_detector.dart';
import 'documents_provider.dart';
import 'widgets/document_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // Chỉ tự mở 1 lần mỗi lần mở app nguội (biến tĩnh sống theo tiến trình),
  // không mở lại khi quay từ nền hay khi về màn chính.
  static bool _launchHandled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _handleLaunch());
  }

  Future<void> _handleLaunch() async {
    if (_launchHandled || !mounted) return;
    _launchHandled = true;
    final prefs = ref.read(launchPrefsProvider);
    if (!prefs.asked) {
      await showLaunchPrefsSheet(context, ref);
      return;
    }
    switch (prefs.target) {
      case LaunchTarget.camera:
        context.push(Routes.scan);
      case LaunchTarget.batch:
        await startBatchScan(context, ref);
      case LaunchTarget.none:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final docsAsync = ref.watch(documentsProvider);
    final docs = docsAsync.value ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Row(children: [
          Image.asset('assets/images/logo_small.png', width: 28, height: 28),
          const SizedBox(width: 8),
          const Text('Scanee', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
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
        const SizedBox(height: 24),
        // Recent docs
        Text(AppLocalizations.of(context).recentDocs,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 12),
        if (docsAsync.isLoading && !docsAsync.hasValue)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (docs.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Column(children: [
              const Icon(Icons.description_outlined, size: 40, color: AppColors.textSecondary),
              const SizedBox(height: 8),
              Text(AppLocalizations.of(context).noRecentDocs,
                  style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ]),
          )
        else
          ...docs.map((doc) => DocumentCard(document: doc)),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        // Nút quét chính mặc định là quét lô; tắt cờ enableBatchScan thì quay về quét đơn.
        onPressed: () => ref.read(remoteConfigProvider).enableBatchScan
            ? startBatchScan(context, ref)
            : context.push(Routes.scan),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        icon: const Icon(Icons.document_scanner_rounded),
        label: const Text('Scan', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

bool _batchScanning = false; // chặn bấm đúp mở bộ quét 2 lần

Future<void> startBatchScan(BuildContext context, WidgetRef ref) async {
  if (_batchScanning) return;
  final budget = requestScanBudget(context, ref);
  if (budget == 0) return;
  _batchScanning = true;
  await showFirstUseTip(context, TipId.batch);
  if (!context.mounted) {
    _batchScanning = false;
    return;
  }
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
    _batchScanning = false;
  }
}


/// Chọn ảnh từ thư viện (nhiều ảnh) rồi mở màn xem lô; [autoClean] áp sẵn
/// filter Tự động (khử bóng, trắng nền) cho cả lô.
Future<void> importFromGallery(BuildContext context, WidgetRef ref,
    {bool autoClean = false}) async {
  final budget = requestScanBudget(context, ref);
  if (budget == 0) return;
  await showFirstUseTip(context, autoClean ? TipId.aiClean : TipId.gallery);
  if (!context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).scanFailed;
  try {
    final picked = await ImagePicker().pickMultiImage(requestFullMetadata: false);
    if (picked.isEmpty || !context.mounted) return;
    final paths = picked.take(budget).map((x) => x.path).toList();
    context.push(Routes.batchReview,
        extra: autoClean ? (paths, ImageFilter.clean) : paths);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}

class _ActionGrid extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rc = ref.watch(remoteConfigProvider);
    final l10n = AppLocalizations.of(context);
    final children = <Widget>[
      _ActionCard(label: l10n.scanSingle, icon: Icons.camera_alt_rounded,
        color: AppColors.primary, onTap: () async {
          await AppTips.single(context);
          if (context.mounted) context.push(Routes.scan);
        }),
      if (rc.enableBatchScan)
        _ActionCard(label: l10n.scanBatch, icon: Icons.burst_mode_rounded,
          color: AppColors.brand, onTap: () => startBatchScan(context, ref)),
      _ActionCard(label: l10n.importGallery, icon: Icons.folder_rounded,
        color: AppColors.brand, onTap: () => importFromGallery(context, ref)),
      _ActionCard(label: l10n.aiClean, icon: Icons.auto_fix_high_rounded,
        color: const Color(0xFFF59E0B),
        onTap: () => importFromGallery(context, ref, autoClean: true)),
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
          Icon(icon, color: (color == AppColors.primary || color == const Color(0xFFF59E0B)) ? AppColors.onPrimary : Colors.white, size: 28),
          const Spacer(),
          Text(label, style: TextStyle(color: (color == AppColors.primary || color == const Color(0xFFF59E0B)) ? AppColors.onPrimary : Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
        ]),
      ),
    ),
  );
}
