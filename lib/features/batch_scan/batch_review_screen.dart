// lib/features/batch_scan/batch_review_screen.dart
import 'dart:io';
import 'dart:typed_data';
import '../../core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/image/auto_straighten.dart';
import '../../core/image/upside_down.dart';
import '../../core/pdf/split_pages.dart';
import '../../core/router/app_router.dart';
import '../../core/tips/first_use_tip.dart';
import '../enhance/filter_strip.dart';
import '../enhance/image_filters.dart';
import 'page_editor_screen.dart';

class BatchReviewScreen extends StatefulWidget {
  const BatchReviewScreen({super.key, required this.pages, this.initialFilter});
  final List<String> pages;
  final ImageFilter? initialFilter;
  @override
  State<BatchReviewScreen> createState() => _BatchReviewScreenState();
}

class _BatchReviewScreenState extends State<BatchReviewScreen> {
  late List<String> _pages;
  Set<int> _breaks = {};
  // Filter per page (keyed by page path); missing = Original.
  final Map<String, ImageFilter> _filters = {};
  final Map<String, Future<Uint8List>> _thumbs = {};
  bool _baking = false;

  ImageFilter _filterOf(String path) => _filters[path] ?? ImageFilter.original;

  Future<Uint8List> _thumbFor(String path) => _thumbs.putIfAbsent(
      '$path|${_filterOf(path).name}',
      () => ImageFilters.previewBytes(path, _filterOf(path), maxDim: 320));

  void _setAll(ImageFilter f) => setState(() {
        for (final p in _pages) {
          f == ImageFilter.original ? _filters.remove(p) : _filters[p] = f;
        }
      });

  Future<void> _editPage(int i) async {
    final old = _pages[i];
    final r = await Navigator.of(context).push<PageEditResult>(
        MaterialPageRoute(
            builder: (_) =>
                PageEditorScreen(path: old, filter: _filterOf(old))));
    if (r == null || !mounted) return;
    setState(() {
      if (r.path != old) {
        _filters.remove(old);
        _pages[i] = r.path;
      }
    });
    if (r.applyAll) {
      _setAll(r.filter);
    } else {
      setState(() => r.filter == ImageFilter.original
          ? _filters.remove(_pages[i])
          : _filters[_pages[i]] = r.filter);
    }
  }

  /// Applies each page's filter (parallel isolates) and returns final paths.
  Future<List<String>> _bake() async {
    final queue = List<int>.generate(_pages.length, (i) => i);
    final out = List<String>.from(_pages);
    Future<void> worker() async {
      while (queue.isNotEmpty) {
        final i = queue.removeAt(0);
        out[i] = await ImageFilters.apply(_pages[i], _filterOf(_pages[i]));
      }
    }

    await Future.wait([for (var k = 0; k < 3; k++) worker()]);
    return out;
  }

  @override
  void initState() {
    super.initState();
    _pages = List.from(widget.pages);
    final f = widget.initialFilter;
    if (f != null && f != ImageFilter.original) {
      for (final p in widget.pages) {
        _filters[p] = f;
      }
    }
    _straightenAll();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) showFirstUseTip(context, TipId.review);
    });
  }

  /// Straightens pages in the background; a page replaced meanwhile by a
  /// reorder or delete is looked up by its original path.
  Future<void> _straightenAll() async {
    // Up to 3 pages at once (each runs in its own isolate); results are
    // applied as they finish, so the first pages show corrected soonest.
    final queue = List<String>.from(widget.pages);
    Future<void> worker() async {
      while (queue.isNotEmpty && mounted) {
        final original = queue.removeAt(0);
        final fixed =
            await UpsideDown.fix(await AutoStraighten.straightenFile(original));
        if (!mounted) return;
        if (fixed == original) continue;
        final i = _pages.indexOf(original);
        if (i >= 0) {
          setState(() {
            final f = _filters.remove(original);
            if (f != null) _filters[fixed] = f;
            _pages[i] = fixed;
          });
        }
      }
    }

    await Future.wait([for (var k = 0; k < 3; k++) worker()]);
  }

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

  /// ReorderableListView reports the target index before removal. Split points
  /// stay at their positions; pages move across them.
  void _reorder(int from, int to) => setState(() {
        if (to > from) to--;
        _pages.insert(to, _pages.removeAt(from));
      });

  /// Leaving this screen loses the whole scanned batch, so ask first.
  Future<void> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context);
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.discardBatchTitle(_pages.length)),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(dialog).pop(false),
              child: Text(l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.of(dialog).pop(true),
              child: Text(l10n.discard)),
        ],
      ),
    );
    if (discard == true && mounted) context.pop();
  }

  /// Bakes the chosen filters, then hands the pages to the export screen.
  Future<void> _goExport({required bool auto}) async {
    if (_baking) return;
    setState(() => _baking = true);
    final baked = await _bake();
    if (!mounted) return;
    setState(() => _baking = false);
    final pages = splitPages(baked, _breaks);
    context.push(auto ? '${Routes.export_}?auto=1' : Routes.export_,
        extra: pages);
  }

  /// One tap: balanced quality (or the Settings choice), automatic file name,
  /// save to Documents and open the share sheet.
  void _export() => _goExport(auto: true);

  /// Opens the export screen to pick the quality preset first.
  void _exportOptions() => _goExport(auto: false);

  void _toggleBreak(int index) => setState(() {
        if (!_breaks.remove(index)) _breaks.add(index);
      });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: Text(l10n.batchScanPages(_pages.length),
              style: const TextStyle(fontWeight: FontWeight.w700)),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back), onPressed: _confirmDiscard),
        ),
        body: Column(children: [
          // One filter for the whole batch; tap a page to tweak it alone.
          FilterStrip(
            sourcePath: _pages.first,
            selected:
                _pages.every((p) => _filterOf(p) == _filterOf(_pages.first))
                    ? _filterOf(_pages.first)
                    : ImageFilter.original,
            onSelect: _setAll,
          ),
          // Page list: tap between two pages to start a new document there.
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.all(16),
              buildDefaultDragHandles: false,
              itemCount: _pages.length,
              onReorder: _reorder,
              itemBuilder: (_, i) =>
                  Column(key: ValueKey(_pages[i]), children: [
                Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: GestureDetector(
                          onTap: () => _editPage(i),
                          child: SizedBox(
                            width: 72,
                            height: 96,
                            child: FutureBuilder<Uint8List>(
                              future: _thumbFor(_pages[i]),
                              builder: (_, snap) => snap.hasData
                                  ? Image.memory(snap.data!,
                                      fit: BoxFit.cover, gaplessPlayback: true)
                                  : Image.file(File(_pages[i]),
                                      fit: BoxFit.cover, cacheWidth: 216),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(l10n.pageN(i + 1),
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                      IconButton(
                        tooltip: l10n.editPage,
                        icon: const Icon(Icons.tune,
                            color: AppColors.textSecondary),
                        onPressed: () => _editPage(i),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: Color(0xFFEF4444)),
                        onPressed: () => _deletePage(i),
                      ),
                      ReorderableDragStartListener(
                        index: i,
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Icon(Icons.drag_handle,
                              color: AppColors.textSecondary),
                        ),
                      ),
                    ]),
                  ),
                ),
                if (i < _pages.length - 1)
                  _SplitDivider(
                    active: _breaks.contains(i + 1),
                    label: _breaks.contains(i + 1)
                        ? l10n.splitNewFile
                        : l10n.splitHere,
                    onTap: () => _toggleBreak(i + 1),
                  ),
              ]),
            ),
          ),

          // Export button
          Padding(
            padding: EdgeInsets.fromLTRB(
                16, 0, 16, MediaQuery.of(context).padding.bottom + 8),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26)),
                ),
                onPressed: _baking ? null : _export,
                child: _baking
                    ? Text(l10n.processingPages)
                    : Text(
                        _breaks.isEmpty
                            ? l10n.batchExportButton(_pages.length)
                            : l10n.exportFiles(_breaks.length + 1),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
          ),
          TextButton(
            onPressed: _exportOptions,
            child: Text(l10n.exportOptions),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ]),
      ),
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
    final color = active ? AppColors.primary : AppColors.textSecondary;
    final line =
        Expanded(child: Divider(color: color, thickness: active ? 2 : 1));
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
