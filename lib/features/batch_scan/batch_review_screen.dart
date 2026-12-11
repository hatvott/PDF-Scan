// lib/features/batch_scan/batch_review_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/pdf/split_pages.dart';
import '../../core/router/app_router.dart';

class BatchReviewScreen extends StatefulWidget {
  const BatchReviewScreen({super.key, required this.pages});
  final List<String> pages;
  @override State<BatchReviewScreen> createState() => _BatchReviewScreenState();
}

class _BatchReviewScreenState extends State<BatchReviewScreen> {
  late List<String> _pages;
  Set<int> _breaks = {};

  @override void initState() { super.initState(); _pages = List.from(widget.pages); }

  void _deletePage(int index) {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).minOnePage)));
      return;
    }
    setState(() {
      _pages.removeAt(index);
      _breaks = breaksAfterDelete(_breaks, index, _pages.length);
    });
  }

  void _export() =>
      context.push(Routes.export_, extra: splitPages(_pages, _breaks));

  void _toggleBreak(int index) => setState(() {
        if (!_breaks.remove(index)) _breaks.add(index);
      });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA), elevation: 0,
        title: Text(l10n.batchScanPages(_pages.length), style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: Column(children: [
        // Page list: tap between two pages to start a new document there.
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _pages.length,
            separatorBuilder: (_, i) => _SplitDivider(
              active: _breaks.contains(i + 1),
              label: _breaks.contains(i + 1) ? l10n.splitNewFile : l10n.splitHere,
              onTap: () => _toggleBreak(i + 1),
            ),
            itemBuilder: (_, i) => Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(File(_pages[i]),
                        width: 72, height: 96, fit: BoxFit.cover, cacheWidth: 216),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(l10n.pageN(i + 1),
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
                    onPressed: () => _deletePage(i),
                  ),
                ]),
              ),
            ),
          ),
        ),

        // Export button
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
          child: SizedBox(
            width: double.infinity, height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF14B8A6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              onPressed: _export,
              child: Text(
                  _breaks.isEmpty
                      ? l10n.batchExportButton(_pages.length)
                      : l10n.exportFiles(_breaks.length + 1),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _SplitDivider extends StatelessWidget {
  const _SplitDivider(
      {required this.active, required this.label, required this.onTap});
  final bool active;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFF147D64) : const Color(0xFF9CA3AF);
    final line = Expanded(child: Divider(color: color, thickness: active ? 2 : 1));
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 44,
        child: Row(children: [
          line,
          const SizedBox(width: 8),
          Icon(Icons.content_cut, size: 16, color: color),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          line,
        ]),
      ),
    );
  }
}
