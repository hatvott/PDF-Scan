import 'dart:io';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../storage/app_paths.dart';

/// Opens the system share sheet for PDF files. Resolves stored paths, checks
/// the files exist, anchors the sheet to [context] (required on iPad and
/// safer on iPhone) and shows a message instead of failing silently.
Future<void> shareFiles(BuildContext context, List<String> paths) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  Rect? origin;
  final box = context.findRenderObject();
  if (box is RenderBox && box.hasSize) {
    origin = box.localToGlobal(Offset.zero) & box.size;
  }
  try {
    final files = <XFile>[];
    for (final p in paths) {
      final resolved = File(p).existsSync() ? p : AppPaths.resolve(p);
      if (File(resolved).existsSync()) files.add(XFile(resolved));
    }
    if (files.isEmpty) {
      messenger?.showSnackBar(
          const SnackBar(content: Text('Không tìm thấy file PDF để chia sẻ')));
      return;
    }
    await Share.shareXFiles(files, sharePositionOrigin: origin);
  } catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text('Không mở được chia sẻ: $e')));
  }
}
