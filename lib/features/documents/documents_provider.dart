import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/storage/database.dart';
import '../../core/storage/repositories/document_repository.dart';

part 'documents_provider.g.dart';

enum SortOrder { dateDesc, nameAsc }

@riverpod
class DocumentsSort extends _$DocumentsSort {
  @override
  SortOrder build() => SortOrder.dateDesc;

  void set(SortOrder order) => state = order;
}

@riverpod
DocumentRepository documentRepository(DocumentRepositoryRef ref) {
  final db = ref.watch(databaseProvider);
  return DocumentRepository(db);
}

@riverpod
Stream<List<Document>> documents(DocumentsRef ref) {
  final repository = ref.watch(documentRepositoryProvider);
  final sortOrder = ref.watch(documentsSortProvider);

  return repository.watchAll().map((docs) {
    final sorted = List<Document>.from(docs);
    if (sortOrder == SortOrder.nameAsc) {
      sorted.sort((a, b) => a.name.compareTo(b.name));
    } else {
      sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
    return sorted;
  });
}
