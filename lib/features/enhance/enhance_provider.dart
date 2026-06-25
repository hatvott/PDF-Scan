import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'image_filters.dart';

part 'enhance_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class EnhanceState {
  const EnhanceState({
    required this.originalPaths,
    required this.selectedFilter,
    required this.isProcessing,
  });

  final List<String> originalPaths;
  final ImageFilter selectedFilter;
  final bool isProcessing;

  EnhanceState copyWith({
    List<String>? originalPaths,
    ImageFilter? selectedFilter,
    bool? isProcessing,
  }) {
    return EnhanceState(
      originalPaths: originalPaths ?? this.originalPaths,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

@riverpod
class EnhanceSession extends _$EnhanceSession {
  @override
  EnhanceState build() => const EnhanceState(
        originalPaths: [],
        selectedFilter: ImageFilter.clean,
        isProcessing: false,
      );

  void init(List<String> paths) {
    state = state.copyWith(originalPaths: List<String>.from(paths));
  }

  void selectFilter(ImageFilter filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  /// Applies the selected filter to all original paths.
  /// Sets [isProcessing] during work; returns the processed paths.
  Future<List<String>> applyAndGetPaths() async {
    state = state.copyWith(isProcessing: true);
    try {
      final processed = await ImageFilters.applyToAll(
        state.originalPaths,
        state.selectedFilter,
      );
      return processed;
    } finally {
      state = state.copyWith(isProcessing: false);
    }
  }
}
