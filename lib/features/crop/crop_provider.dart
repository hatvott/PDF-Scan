import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'crop_provider.g.dart';

@riverpod
class CropSession extends _$CropSession {
  @override
  List<String> build() => [];

  void init(List<String> paths) => state = List<String>.from(paths);

  void removePage(int index) {
    final updated = List<String>.from(state)..removeAt(index);
    state = updated;
  }

  void reorder(int oldIndex, int newIndex) {
    final updated = List<String>.from(state);
    // PageView reorder: if moving forward, adjust for the removal offset.
    if (oldIndex < newIndex) newIndex -= 1;
    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex, item);
    state = updated;
  }
}
