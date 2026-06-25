import 'package:drift/drift.dart';

@DataClassName('Document')
class DocumentsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 255)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get pageCount => integer().withDefault(const Constant(0))();
  TextColumn get pdfPath => text().nullable()();
}
