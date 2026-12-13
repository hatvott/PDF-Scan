import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/share_files.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/date_formatter.dart';
import '../documents_provider.dart';

// Temporary data class — will be replaced by ScannedDocument (Hive) in Task 2.
class Document {
  final String id;
  final String name;
  final DateTime createdAt;
  final int pageCount;
  final String? pdfPath;
  final String? thumbPath;

  const Document({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.pageCount,
    this.pdfPath,
    this.thumbPath,
  });
}

class DocumentCard extends ConsumerWidget {
  const DocumentCard({super.key, required this.document});

  final Document document;

  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(text: document.name);
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Document name'),
          onSubmitted: (v) => Navigator.of(ctx).pop(v.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (newName != null && newName.isNotEmpty && newName != document.name) {
      await ref.read(documentStoreProvider).updateName(document.id, newName);
      ref.invalidate(documentsProvider);
    }
  }

  Future<void> _share(BuildContext context) async {
    if (document.pdfPath == null) return;
    await shareFiles(context, [document.pdfPath!]);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete document?'),
        content: Text('"${document.name}" will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Delete',
                style: TextStyle(color: Colors.red[600])),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(documentStoreProvider).delete(document.id);
      ref.invalidate(documentsProvider);
      if (document.pdfPath != null) {
        await File(document.pdfPath!).delete().catchError((Object _) => File(document.pdfPath!));
      }
    }
  }

  void _showOptionsSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.drive_file_rename_outline),
              title: const Text('Rename', style: AppTextStyles.body),
              onTap: () {
                Navigator.of(ctx).pop();
                _rename(context, ref);
              },
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined),
              title: const Text('Share', style: AppTextStyles.body),
              enabled: document.pdfPath != null,
              onTap: document.pdfPath != null
                  ? () {
                      Navigator.of(ctx).pop();
                      _share(context);
                    }
                  : null,
            ),
            ListTile(
              leading: Icon(Icons.delete_outline, color: Colors.red[600]),
              title: Text(
                'Delete',
                style: AppTextStyles.body.copyWith(color: Colors.red[600]),
              ),
              onTap: () {
                Navigator.of(ctx).pop();
                _delete(context, ref);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPdf = document.pdfPath != null;

    return GestureDetector(
      onTap: () => context.push('${Routes.documentDetail}/${document.id}'),
      onLongPress: () => _showOptionsSheet(context, ref),
      child: Card(
        elevation: 0,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border),
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 120,
              child: Container(
                color: AppColors.border,
                child: (document.thumbPath != null &&
                        File(document.thumbPath!).existsSync())
                    ? Image.file(File(document.thumbPath!),
                        fit: BoxFit.cover, cacheWidth: 360)
                    : hasPdf
                    ? const Center(
                        child: Icon(
                          Icons.picture_as_pdf_outlined,
                          size: 48,
                          color: AppColors.primary,
                        ),
                      )
                    : const Center(
                        child: Icon(
                          Icons.insert_drive_file_outlined,
                          size: 48,
                          color: AppColors.textSecondary,
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.name,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${DateFormatter.toDisplay(document.createdAt)} · ${AppLocalizations.of(context).batchScanPages(document.pageCount)}',
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}