import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path/path.dart' as p;
import '../../core/ocr/ocr_service.dart';
import '../../core/pdf/pdf_builder.dart';
import '../../core/premium/premium_feature.dart';
import '../../core/services/enhance_service.dart';
import '../../core/providers/core_providers.dart';
import '../../core/storage/app_paths.dart';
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
    this.searchable = false,
    this.autoName = false,
    this.aiClean = false,
  });

  /// One list of page images per PDF file to produce.
  final List<List<String>> groups;
  final CompressionPreset preset;
  final ExportStatus status;
  final List<String> pdfPaths;

  /// True when a size-capped export could not get a file under its cap.
  final bool overLimit;
  final String? errorMessage;

  /// Advanced options (see [PremiumFeature]); all off by default.
  final bool searchable;
  final bool autoName;
  final bool aiClean;

  ExportState copyWith({
    CompressionPreset? preset,
    ExportStatus? status,
    List<String>? pdfPaths,
    bool? overLimit,
    String? errorMessage,
    bool? searchable,
    bool? autoName,
    bool? aiClean,
  }) {
    return ExportState(
      groups: groups,
      preset: preset ?? this.preset,
      status: status ?? this.status,
      pdfPaths: pdfPaths ?? this.pdfPaths,
      overLimit: overLimit ?? this.overLimit,
      errorMessage: errorMessage ?? this.errorMessage,
      searchable: searchable ?? this.searchable,
      autoName: autoName ?? this.autoName,
      aiClean: aiClean ?? this.aiClean,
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

  void setOption({bool? searchable, bool? autoName, bool? aiClean}) {
    state = state.copyWith(
        searchable: searchable, autoName: autoName, aiClean: aiClean);
  }

  /// Copies of [pages] cleaned with the auto filter ("AI Clean").
  Future<List<String>> _clean(List<String> pages) async {
    final service = EnhanceService();
    final out = <String>[];
    for (final path in pages) {
      final bytes = await File(path).readAsBytes();
      final cleaned = await service.apply(bytes, EnhanceFilter.auto);
      final dot = path.lastIndexOf('.');
      final target = '${dot < 0 ? path : path.substring(0, dot)}_clean.jpg';
      await File(target).writeAsBytes(cleaned);
      out.add(target);
    }
    return out;
  }

  /// Builds one PDF per group and returns the saved paths, or null on error.
  Future<List<String>?> buildPdfs() async {
    // Prevent re-export if already done in this session.
    if (state.status == ExportStatus.done) return state.pdfPaths;
    state = state.copyWith(status: ExportStatus.building);
    final built = <String>[];
    // Locked options are dropped here too, not only hidden in the UI.
    final access = ref.read(premiumAccessProvider);
    final clean = state.aiClean && access.canUse(PremiumFeature.aiClean);
    final searchable =
        state.searchable && access.canUse(PremiumFeature.searchablePdf);
    final autoName = state.autoName && access.canUse(PremiumFeature.autoName);
    try {
      var overLimit = false;
      // Thumbnails of each part's first page start now and finish while the
      // PDFs are being built.
      final stamp = DateTime.now().millisecondsSinceEpoch;
      final thumbJobs = [
        for (var i = 0; i < state.groups.length; i++)
          AppPaths.saveThumbnail(state.groups[i].first, '${stamp}_$i'),
      ];
      for (final group in state.groups) {
        final pages = clean ? await _clean(group) : group;
        List<OcrPage?>? ocr;
        if (searchable || autoName) {
          final service = OcrService();
          ocr = await Future.wait([for (final page in pages) service.recognize(page)]);
        }
        final name = autoName ? suggestFileName(ocr?.first, DateTime.now()) : null;
        final path = await PdfBuilder.build(
          imagePaths: pages,
          preset: state.preset,
          ocr: searchable ? ocr : null,
          fileName: name == null ? null : '$name.pdf',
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
        final id = '${stamp}_$i';
        final thumb = await thumbJobs[i];
        await ref.read(documentStoreProvider).save(ScannedDocument(
              id: id,
              name: p.basenameWithoutExtension(built[i]),
              pdfPath: built[i],
              thumbPaths: [if (thumb != null) thumb],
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
