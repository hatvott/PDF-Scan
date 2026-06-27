// test/core/storage/document_store_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:free_pdf_scanner/core/storage/document_store.dart';
import 'package:free_pdf_scanner/core/storage/models/scanned_document.dart';

void main() {
  late DocumentStore store;
  late Box<ScannedDocument> box;

  setUpAll(() async {
    // Use in-memory Hive for tests
    Hive.init('/tmp/hive_test');
    Hive.registerAdapter(ScannedDocumentAdapter());
  });

  setUp(() async {
    box = await Hive.openBox<ScannedDocument>('test_docs_${DateTime.now().millisecondsSinceEpoch}');
    store = DocumentStore(box);
  });

  tearDown(() async => box.deleteFromDisk());

  ScannedDocument makeDoc(String id) => ScannedDocument(
    id: id,
    name: 'Doc $id',
    pdfPath: '/tmp/$id.pdf',
    thumbPaths: ['/tmp/${id}_thumb.jpg'],
    pageCount: 1,
    createdAt: DateTime(2026, 1, 1),
    fileSizeBytes: 1024,
  );

  test('save and retrieve document', () async {
    await store.save(makeDoc('a'));
    final all = store.getAll();
    expect(all.length, 1);
    expect(all.first.id, 'a');
  });

  test('getAll returns sorted newest first', () async {
    await store.save(ScannedDocument(
      id: 'old', name: 'Old', pdfPath: '', thumbPaths: [],
      pageCount: 1, createdAt: DateTime(2026, 1, 1), fileSizeBytes: 0,
    ));
    await store.save(ScannedDocument(
      id: 'new', name: 'New', pdfPath: '', thumbPaths: [],
      pageCount: 1, createdAt: DateTime(2026, 6, 1), fileSizeBytes: 0,
    ));
    expect(store.getAll().first.id, 'new');
  });

  test('delete removes document', () async {
    await store.save(makeDoc('a'));
    await store.delete('a');
    expect(store.getAll(), isEmpty);
  });

  test('getById returns null for missing id', () {
    expect(store.getById('missing'), isNull);
  });
}
