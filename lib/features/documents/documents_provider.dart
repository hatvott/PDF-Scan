import '../../core/storage/app_paths.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/providers/core_providers.dart';
import 'widgets/document_card.dart';

part 'documents_provider.g.dart';

enum SortOrder { dateDesc, nameAsc }

@riverpod
class DocumentsSort extends _$DocumentsSort {
  @override
  SortOrder build() => SortOrder.dateDesc;

  void set(SortOrder order) => state = order;
}

/// Reads all documents from the Hive-backed [DocumentStore] and maps them to
/// the UI [Document] model used by [DocumentCard].
final documentsProvider = Provider<AsyncValue<List<Document>>>((ref) {
  final store = ref.watch(documentStoreProvider);
  final scannedDocs = store.getAll();
  final docs = scannedDocs
      .map(
        (d) => Document(
          id: d.id,
          name: d.name,
          createdAt: d.createdAt,
          pageCount: d.pageCount,
          pdfPath: AppPaths.resolve(d.pdfPath),
          thumbPath: d.thumbPaths.isEmpty
              ? null
              : AppPaths.resolve(d.thumbPaths.first),
        ),
      )
      .toList();
  return AsyncData(docs);
});
