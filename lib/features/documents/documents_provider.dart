import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'widgets/document_card.dart';

part 'documents_provider.g.dart';

enum SortOrder { dateDesc, nameAsc }

@riverpod
class DocumentsSort extends _$DocumentsSort {
  @override
  SortOrder build() => SortOrder.dateDesc;

  void set(SortOrder order) => state = order;
}

// Temporary stub — will be replaced by Hive-backed DocumentStore in Task 7.
// Returns an empty list until the full data layer is wired.
final documentsProvider = StateProvider<AsyncValue<List<Document>>>(
  (_) => const AsyncData([]),
);
