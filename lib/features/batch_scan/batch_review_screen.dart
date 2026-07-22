// lib/features/batch_scan/batch_review_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class BatchReviewScreen extends ConsumerStatefulWidget {
  const BatchReviewScreen({super.key, required this.pages});
  final List<String> pages;
  @override ConsumerState<BatchReviewScreen> createState() => _BatchReviewScreenState();
}

class _BatchReviewScreenState extends ConsumerState<BatchReviewScreen> {
  late List<String> _pages;

  @override void initState() { super.initState(); _pages = List.from(widget.pages); }

  void _deletePage(int index) {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).minOnePage)));
      return;
    }
    setState(() => _pages.removeAt(index));
  }

  void _export() => context.push(Routes.export_, extra: _pages);

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    final points = ref.watch(pointsProvider);
    final isPro = ref.watch(isProProvider);
    final cost = _pages.length * rc.pageCost;
    final remaining = points - cost;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA), elevation: 0,
        title: Text(l10n.batchScanPages(_pages.length), style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: Column(children: [
        // Cost preview strip
        if (!isPro)
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: remaining < 0 ? const Color(0xFFFEF2F2) : const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(children: [
              const Icon(Icons.info_outline, size: 16),
              const SizedBox(width: 8),
              Text(
                l10n.deductPreview(_pages.length, cost, remaining < 0 ? 0 : remaining),
                style: TextStyle(
                  color: remaining < 0 ? const Color(0xFFDC2626) : const Color(0xFF065F46),
                  fontWeight: FontWeight.w600, fontSize: 13,
                ),
              ),
              if (remaining < 0) ...[
                const Spacer(),
                GestureDetector(
                  onTap: () => context.push(Routes.earnPoints),
                  child: Text('${l10n.earnPoints} →',
                    style: const TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              ],
            ]),
          ),

        // Page grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 0.75),
            itemCount: _pages.length,
            itemBuilder: (_, i) => Stack(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(_pages[i]), fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              ),
              Positioned(
                top: 4, left: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
                  child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                ),
              ),
              Positioned(
                top: 4, right: 4,
                child: GestureDetector(
                  onTap: () => _deletePage(i),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                    child: const Icon(Icons.close, color: Colors.white, size: 14),
                  ),
                ),
              ),
            ]),
          ),
        ),

        // Export button
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity, height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: remaining < 0 && !isPro ? Colors.grey : const Color(0xFF14B8A6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: remaining < 0 && !isPro ? null : _export,
              child: Text(l10n.batchExportButton(_pages.length),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}
