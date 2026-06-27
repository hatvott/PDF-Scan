import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/pdf/pdf_builder.dart';

part 'export_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

enum ExportStatus { idle, building, done, error }

class ExportState {
  const ExportState({
    required this.imagePaths,
    required this.preset,
    required this.status,
    this.pdfPath,
    this.errorMessage,
  });

  final List<String> imagePaths;
  final CompressionPreset preset;
  final ExportStatus status;
  final String? pdfPath;
  final String? errorMessage;

  ExportState copyWith({
    List<String>? imagePaths,
    CompressionPreset? preset,
    ExportStatus? status,
    String? pdfPath,
    String? errorMessage,
  }) {
    return ExportState(
      imagePaths: imagePaths ?? this.imagePaths,
      preset: preset ?? this.preset,
      status: status ?? this.status,
      pdfPath: pdfPath ?? this.pdfPath,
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
  ExportState build() => const ExportState(
        imagePaths: [],
        preset: CompressionPreset.balanced,
        status: ExportStatus.idle,
      );

  void init(List<String> paths) {
    state = state.copyWith(imagePaths: List<String>.from(paths));
  }

  void selectPreset(CompressionPreset preset) {
    state = state.copyWith(preset: preset);
  }

  /// Builds the PDF and returns the saved file path, or null on error.
  Future<String?> buildPdf() async {
    state = state.copyWith(status: ExportStatus.building);
    try {
      final path = await PdfBuilder.build(
        imagePaths: state.imagePaths,
        preset: state.preset,
      );
      // TODO: persist to DocumentStore (documentStoreProvider) in Task 7
      state = state.copyWith(status: ExportStatus.done, pdfPath: path);
      return path;
    } catch (e) {
      state = state.copyWith(
        status: ExportStatus.error,
        errorMessage: e.toString(),
      );
      return null;
    }
  }
}
