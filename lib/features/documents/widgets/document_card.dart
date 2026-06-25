import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/storage/repositories/document_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/date_formatter.dart';

class DocumentCard extends StatelessWidget {
  const DocumentCard({super.key, required this.document});

  final Document document;

  void _showOptionsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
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
                title: Text('Rename', style: AppTextStyles.body),
                onTap: () {
                  Navigator.of(ctx).pop();
                  // TODO: implement rename
                },
              ),
              ListTile(
                leading: const Icon(Icons.share_outlined),
                title: Text('Share', style: AppTextStyles.body),
                onTap: () {
                  Navigator.of(ctx).pop();
                  // TODO: implement share
                },
              ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: Colors.red[600]),
                title: Text(
                  'Delete',
                  style: AppTextStyles.body.copyWith(color: Colors.red[600]),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  // TODO: implement delete
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPdf = document.pdfPath != null;

    return GestureDetector(
      onTap: () => _showOptionsSheet(context),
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
            Expanded(
              child: Container(
                color: const Color(0xFFF0F0F0),
                child: hasPdf
                    ? Center(
                        child: Icon(
                          Icons.picture_as_pdf_outlined,
                          size: 48,
                          color: AppColors.primary,
                        ),
                      )
                    : Center(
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
                    '${DateFormatter.toDisplay(document.createdAt)} · ${document.pageCount} pages',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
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
