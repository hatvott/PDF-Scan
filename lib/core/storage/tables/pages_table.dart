import 'package:drift/drift.dart';
import 'documents_table.dart';

@DataClassName('ScanPage')
class PagesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(
      DocumentsTable, #id,
      onDelete: KeyAction.cascade)();
  TextColumn get imagePath => text()();
  IntColumn get displayOrder => integer()();
}
