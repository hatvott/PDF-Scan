// lib/features/documents/document_detail_screen.dart
import '../../core/storage/app_paths.dart';
import 'dart:io';
import '../../core/theme/app_colors.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'documents_provider.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import 'widgets/document_card.dart';

class DocumentDetailScreen extends ConsumerWidget {
  const DocumentDetailScreen({super.key, required this.documentId});
  final String documentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final docsAsync = ref.watch(documentsProvider);
    final docs = docsAsync.value ?? [];
    final doc = docs.where((d) => d.id == documentId).firstOrNull;

    if (doc == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.document)),
        body: Center(child: Text(l10n.documentNotFound)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background, elevation: 0,
        title: Text(doc.name, style: const TextStyle(fontWeight: FontWeight.w700),
          maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          // Share
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () async {
              if (doc.pdfPath != null) {
                await Share.shareXFiles([XFile(AppPaths.resolve(doc.pdfPath!))]);
              }
            },
          ),
          // Delete
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
            onPressed: () => _confirmDelete(context, ref, doc),
          ),
        ],
      ),
      body: Column(children: [
        // Metadata row
        Container(
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(_formatDate(doc.createdAt), style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(width: 16),
            const Icon(Icons.insert_drive_file_outlined, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(l10n.batchScanPages(doc.pageCount), style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          ]),
        ),

        // PDF preview (first page thumbnail or placeholder)
        Expanded(
          child: doc.pdfPath != null && File(AppPaths.resolve(doc.pdfPath!)).existsSync()
            ? _PdfPreview(pdfPath: AppPaths.resolve(doc.pdfPath!))
            : const Center(child: Icon(Icons.picture_as_pdf, size: 80, color: AppColors.primary)),
        ),

        if (doc.pdfPath != null)
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  icon: const Icon(Icons.share),
                  label: Text(l10n.exportShare),
                  onPressed: () => Share.shareXFiles([XFile(AppPaths.resolve(doc.pdfPath!))]),
                ),
              ),
            ),
          ),
      ]),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, Document doc) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.deleteDocTitle),
        content: Text(l10n.deleteDocBody(doc.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEF4444)),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      // Remove from Hive store so the document list stays consistent
      await ref.read(documentStoreProvider).delete(doc.id);
      // Delete PDF file from disk if it exists
      if (doc.pdfPath != null) {
        await File(AppPaths.resolve(doc.pdfPath!)).delete().catchError((Object _) => File(AppPaths.resolve(doc.pdfPath!)));
      }
      if (context.mounted) {
        // Force documentsProvider to re-read from Hive
        ref.invalidate(documentsProvider);
        context.pop();
      }
    }
  }
}

// Renders every page of the PDF via the `printing` plugin (pdfium) and shows
// them as one continuous vertical scroll (whole file, not page by page).
// Pages are appended as they rasterize; falls back to a PDF icon on error.
class _PdfPreview extends StatefulWidget {
  final String pdfPath;
  const _PdfPreview({required this.pdfPath});

  @override
  State<_PdfPreview> createState() => _PdfPreviewState();
}

class _PdfPreviewState extends State<_PdfPreview> {
  final List<Uint8List> _pages = [];
  bool _done = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _render();
  }

  Future<void> _render() async {
    try {
      final bytes = await File(widget.pdfPath).readAsBytes();
      await for (final page in Printing.raster(bytes, dpi: 110)) {
        final png = await page.toPng();
        if (!mounted) return;
        setState(() => _pages.add(png));
      }
    } catch (_) {
      if (mounted && _pages.isEmpty) _failed = true;
    }
    if (mounted) setState(() => _done = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_pages.isEmpty) {
      return Center(
        child: (_done || _failed)
            ? const Icon(Icons.picture_as_pdf, size: 64, color: AppColors.primary)
            : const CircularProgressIndicator(color: AppColors.primary),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      itemCount: _pages.length + (_done ? 0 : 1),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        if (i >= _pages.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
          );
        }
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 8)],
          ),
          child: Image.memory(_pages[i], fit: BoxFit.fitWidth),
        );
      },
    );
  }
}
