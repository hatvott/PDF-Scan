// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scanned_document.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ScannedDocumentAdapter extends TypeAdapter<ScannedDocument> {
  @override
  final int typeId = 0;

  @override
  ScannedDocument read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ScannedDocument(
      id: fields[0] as String,
      name: fields[1] as String,
      pdfPath: fields[2] as String,
      thumbPaths: (fields[3] as List).cast<String>(),
      pageCount: fields[4] as int,
      createdAt: fields[5] as DateTime,
      fileSizeBytes: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ScannedDocument obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.pdfPath)
      ..writeByte(3)
      ..write(obj.thumbPaths)
      ..writeByte(4)
      ..write(obj.pageCount)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.fileSizeBytes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScannedDocumentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
