// lib/features/documents/document_detail_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'documents_provider.dart';
import '../../core/providers/core_providers.dart';
import 'widgets/document_card.dart';

class DocumentDetailScreen extends ConsumerWidget {
  const DocumentDetailScreen({super.key, required this.documentId});
  final String documentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docsAsync = ref.watch(documentsProvider);
    final docs = docsAsync.value ?? [];
    final doc = docs.where((d) => d.id == documentId).firstOrNull;

    if (doc == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tài liệu')),
        body: const Center(child: Text('Không tìm thấy tài liệu')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA), elevation: 0,
        title: Text(doc.name, style: const TextStyle(fontWeight: FontWeight.w700),
          maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          // Share
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () async {
              if (doc.pdfPath != null) {
                await Share.shareXFiles([XFile(doc.pdfPath!)]);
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
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 16, color: Color(0xFF6B7280)),
            const SizedBox(width: 6),
            Text(_formatDate(doc.createdAt), style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
            const SizedBox(width: 16),
            const Icon(Icons.insert_drive_file_outlined, size: 16, color: Color(0xFF6B7280)),
            const SizedBox(width: 6),
            Text('${doc.pageCount} trang', style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
          ]),
        ),

        // PDF preview (first page thumbnail or placeholder)
        Expanded(
          child: doc.pdfPath != null && File(doc.pdfPath!).existsSync()
            ? _PdfPreview(pdfPath: doc.pdfPath!)
            : const Center(child: Icon(Icons.picture_as_pdf, size: 80, color: Color(0xFF14B8A6))),
        ),

        const SizedBox(height: 16),
      ]),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, Document doc) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xóa tài liệu?'),
        content: Text('Xóa "${doc.name}" vĩnh viễn.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hủy')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEF4444)),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      // Remove from Hive store so the document list stays consistent
      await ref.read(documentStoreProvider).delete(doc.id);
      // Delete PDF file from disk if it exists
      if (doc.pdfPath != null) {
        await File(doc.pdfPath!).delete().catchError((Object _) => File(doc.pdfPath!));
      }
      if (context.mounted) {
        // Force documentsProvider to re-read from Hive
        ref.invalidate(documentsProvider);
        context.pop();
      }
    }
  }
}

// Simple PDF preview placeholder (real PDF rendering requires native plugin)
class _PdfPreview extends StatelessWidget {
  final String pdfPath;
  const _PdfPreview({required this.pdfPath});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white, borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12)],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.picture_as_pdf, size: 64, color: Color(0xFF14B8A6)),
          SizedBox(height: 12),
          Text('PDF preview', style: TextStyle(color: Color(0xFF6B7280))),
        ]),
      ),
    ),
  );
}
