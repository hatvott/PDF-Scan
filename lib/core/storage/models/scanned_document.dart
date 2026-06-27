// lib/core/storage/models/scanned_document.dart
import 'package:hive/hive.dart';

part 'scanned_document.g.dart';

@HiveType(typeId: 0)
class ScannedDocument extends HiveObject {
  @HiveField(0) final String id;
  @HiveField(1)       String name;
  @HiveField(2) final String pdfPath;
  @HiveField(3) final List<String> thumbPaths;
  @HiveField(4) final int pageCount;
  @HiveField(5) final DateTime createdAt;
  @HiveField(6)       int fileSizeBytes;

  ScannedDocument({
    required this.id,
    required this.name,
    required this.pdfPath,
    required this.thumbPaths,
    required this.pageCount,
    required this.createdAt,
    required this.fileSizeBytes,
  });
}
