import 'package:drift/drift.dart';
import '../database.dart';

class DocumentRepository {
  final AppDatabase _db;
  DocumentRepository(this._db);

  Future<List<Document>> getAll() =>
      (_db.select(_db.documentsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Stream<List<Document>> watchAll() =>
      (_db.select(_db.documentsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<int> insert(DocumentsTableCompanion entry) =>
      _db.into(_db.documentsTable).insert(entry);

  Future<void> updatePdfPath(int id, String path) =>
      (_db.update(_db.documentsTable)..where((t) => t.id.equals(id)))
          .write(DocumentsTableCompanion(pdfPath: Value(path)));

  Future<void> updateName(int id, String name) =>
      (_db.update(_db.documentsTable)..where((t) => t.id.equals(id)))
          .write(DocumentsTableCompanion(name: Value(name)));

  Future<void> delete(int id) =>
      (_db.delete(_db.documentsTable)..where((t) => t.id.equals(id))).go();

  Stream<List<ScanPage>> watchPages(int documentId) =>
      (_db.select(_db.pagesTable)
            ..where((t) => t.documentId.equals(documentId))
            ..orderBy([(t) => OrderingTerm.asc(t.displayOrder)]))
          .watch();

  Future<int> insertPage(PagesTableCompanion entry) =>
      _db.into(_db.pagesTable).insert(entry);

  Future<void> deletePage(int pageId) =>
      (_db.delete(_db.pagesTable)..where((t) => t.id.equals(pageId))).go();

  Future<void> reorderPage(int pageId, int newOrder) =>
      (_db.update(_db.pagesTable)..where((t) => t.id.equals(pageId)))
          .write(PagesTableCompanion(displayOrder: Value(newOrder)));
}
