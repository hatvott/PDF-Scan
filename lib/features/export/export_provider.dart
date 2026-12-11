import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path/path.dart' as p;
import '../../core/pdf/pdf_builder.dart';
import '../../core/providers/core_providers.dart';
import '../../core/storage/models/scanned_document.dart';
import '../documents/documents_provider.dart';

part 'export_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

enum ExportStatus { idle, building, done, error }

class ExportState {
  const ExportState({
    required this.groups,
    required this.preset,
    required this.status,
    this.pdfPaths = const [],
    this.overLimit = false,
    this.errorMessage,
  });

  /// One list of page images per PDF file to produce.
  final List<List<String>> groups;
  final CompressionPreset preset;
  final ExportStatus status;
  final List<String> pdfPaths;

  /// True when a size-capped export could not get a file under its cap.
  final bool overLimit;
  final String? errorMessage;

  ExportState copyWith({
    CompressionPreset? preset,
    ExportStatus? status,
    List<String>? pdfPaths,
    bool? overLimit,
    String? errorMessage,
  }) {
    return ExportState(
      groups: groups,
      preset: preset ?? this.preset,
      status: status ?? this.status,
      pdfPaths: pdfPaths ?? this.pdfPaths,
      overLimit: overLimit ?? this.overLimit,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

@riverpod
class ExportSession extends _$ExportSession {
  @override
  ExportState build() => ExportState(
        groups: const [],
        preset: _defaultPreset(),
        status: ExportStatus.idle,
      );

  /// The "PDF quality" choice from Settings.
  CompressionPreset _defaultPreset() =>
      switch (ref.read(settingsProvider).outputQuality) {
        'compact' => CompressionPreset.smallFile,
        'best' => CompressionPreset.bestQuality,
        _ => CompressionPreset.balanced,
      };

  void init(List<List<String>> groups) {
    state = ExportState(
      groups: [for (final g in groups) List<String>.from(g)],
      preset: _defaultPreset(),
      status: ExportStatus.idle,
    );
  }

  void selectPreset(CompressionPreset preset) {
    state = state.copyWith(preset: preset);
  }

  /// Builds one PDF per group and returns the saved paths, or null on error.
  Future<List<String>?> buildPdfs() async {
    // Prevent re-export if already done in this session.
    if (state.status == ExportStatus.done) return state.pdfPaths;
    state = state.copyWith(status: ExportStatus.building);
    final built = <String>[];
    try {
      var overLimit = false;
      for (final pages in state.groups) {
        final path = await PdfBuilder.build(
          imagePaths: pages,
          preset: state.preset,
        );
        built.add(path);
      }

      // Persist only after every file was built, so a retry cannot leave
      // half a batch in the document list.
      // Newest first in the list: save the last part first so part 1 ends on top.
      for (var i = built.length - 1; i >= 0; i--) {
        final pages = state.groups[i];
        final size = await File(built[i]).length();
        final cap = state.preset.maxBytes;
        if (cap != null && size > cap) overLimit = true;
        final now = DateTime.now();
        await ref.read(documentStoreProvider).save(ScannedDocument(
              id: '${now.millisecondsSinceEpoch}_$i',
              name: p.basenameWithoutExtension(built[i]),
              pdfPath: built[i],
              thumbPaths: List<String>.from(pages),
              pageCount: pages.length,
              createdAt: now,
              fileSizeBytes: size,
            ));
      }
      ref.invalidate(documentsProvider);

      state = state.copyWith(
          status: ExportStatus.done, pdfPaths: built, overLimit: overLimit);
      return built;
    } catch (e) {
      for (final path in built) {
        final file = File(path);
        if (file.existsSync()) file.deleteSync();
      }
      state = state.copyWith(
        status: ExportStatus.error,
        errorMessage: e.toString(),
      );
      return null;
    }
  }
}
