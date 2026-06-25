import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../core/ads/ad_manager.dart';
import '../../core/ads/ads_provider.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'documents_provider.dart';
import 'widgets/document_card.dart';
import 'widgets/empty_state.dart';

class DocumentsScreen extends ConsumerStatefulWidget {
  const DocumentsScreen({super.key});

  @override
  ConsumerState<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends ConsumerState<DocumentsScreen> {
  BannerAd? _bannerAd;
  bool _bannerAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAdIfNeeded();
  }

  Future<void> _loadBannerAdIfNeeded() async {
    final isAdFree = ref.read(isAdFreeProvider);
    if (isAdFree) return;

    final ad = await AdManager().loadBannerAd(AdSize.banner);
    if (ad != null && mounted) {
      setState(() {
        _bannerAd = ad;
        _bannerAdLoaded = true;
      });
    }
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  void _onSortSelected(SortOrder order) {
    ref.read(documentsSortProvider.notifier).set(order);
  }

  @override
  Widget build(BuildContext context) {
    final documentsAsync = ref.watch(documentsProvider);
    final sortOrder = ref.watch(documentsSortProvider);
    final isAdFree = ref.watch(isAdFreeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          'Free PDF Scanner',
          style: AppTextStyles.screenTitle.copyWith(color: AppColors.textPrimary),
        ),
        actions: [
          PopupMenuButton<SortOrder>(
            icon: const Icon(Icons.sort, color: AppColors.textPrimary),
            tooltip: 'Sort',
            onSelected: _onSortSelected,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: SortOrder.dateDesc,
                child: Row(
                  children: [
                    if (sortOrder == SortOrder.dateDesc)
                      const Icon(Icons.check, size: 18, color: AppColors.primary)
                    else
                      const SizedBox(width: 18),
                    const SizedBox(width: 8),
                    const Text('Sort by date'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: SortOrder.nameAsc,
                child: Row(
                  children: [
                    if (sortOrder == SortOrder.nameAsc)
                      const Icon(Icons.check, size: 18, color: AppColors.primary)
                    else
                      const SizedBox(width: 18),
                    const SizedBox(width: 8),
                    const Text('Sort by name'),
                  ],
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary),
            tooltip: 'Settings',
            onPressed: () => context.go(Routes.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: documentsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Something went wrong. Please restart the app.',
                    style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              data: (docs) {
                if (docs.isEmpty) return const EmptyState();
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: docs.length,
                  itemBuilder: (_, index) => DocumentCard(document: docs[index]),
                );
              },
            ),
          ),
          if (!isAdFree && _bannerAdLoaded && _bannerAd != null)
            SizedBox(
              height: 50,
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        tooltip: 'Scan document',
        onPressed: () => context.go(Routes.scan),
        child: const Icon(Icons.document_scanner_outlined),
      ),
    );
  }
}
