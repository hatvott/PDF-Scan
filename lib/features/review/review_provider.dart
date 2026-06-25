import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_provider.g.dart';

@riverpod
class ReviewSession extends _$ReviewSession {
  @override
  List<String> build() => [];

  void init(List<String> paths) => state = List<String>.from(paths);

  void deletePage(int index) {
    if (state.length <= 1) return; // guard: keep at least 1 page
    final updated = List<String>.from(state)..removeAt(index);
    state = updated;
  }

  void reorder(int oldIndex, int newIndex) {
    final updated = List<String>.from(state);
    if (oldIndex < newIndex) newIndex -= 1;
    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex, item);
    state = updated;
  }

  void addPages(List<String> newPaths) {
    state = [...state, ...newPaths];
  }
}
