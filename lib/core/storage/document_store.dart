// lib/core/storage/document_store.dart
import 'package:hive/hive.dart';
import 'models/scanned_document.dart';

class DocumentStore {
  final Box<ScannedDocument> _box;

  const DocumentStore(this._box);

  Future<void> save(ScannedDocument doc) => _box.put(doc.id, doc);

  List<ScannedDocument> getAll() {
    final docs = _box.values.toList();
    docs.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return docs;
  }

  Future<void> delete(String id) => _box.delete(id);

  ScannedDocument? getById(String id) => _box.get(id);

  Future<void> updateName(String id, String newName) async {
    final doc = _box.get(id);
    if (doc == null) return;
    doc.name = newName;
    await doc.save();
  }
}
