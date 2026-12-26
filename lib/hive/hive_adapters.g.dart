// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class PaperAdapter extends TypeAdapter<Paper> {
  @override
  final typeId = 0;

  @override
  Paper read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3, field4, field5, field6, field7;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        case 7:
          field7 = reader.read();
        default:
          reader.read();
      }
    }
    return Paper(
      id: field0 as String,
      title: field1 as String,
      authors: (field2 as List).cast<String>(),
      publicationYear: (field3 as num?)?.toInt(),
      abstractText: field4 as String?,
      doi: field5 as String?,
      citationCount: (field6 as num?)?.toInt(),
      paperUrl: field7 as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Paper obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.authors)
      ..writeByte(3)
      ..write(obj.publicationYear)
      ..writeByte(4)
      ..write(obj.abstractText)
      ..writeByte(5)
      ..write(obj.doi)
      ..writeByte(6)
      ..write(obj.citationCount)
      ..writeByte(7)
      ..write(obj.paperUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaperAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RecordAdapter extends TypeAdapter<Record> {
  @override
  final typeId = 1;

  @override
  Record read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3, field4, field5, field6, field7;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        case 7:
          field7 = reader.read();
        default:
          reader.read();
      }
    }
    return Record(
      id: field0 as String,
      paperId: field1 as String,
      status: field2 == null ? 'Unread' : field2 as String,
      notes: field3 == null ? '' : field3 as String,
      tags: field4 == null ? const [] : (field4 as List).cast<String>(),
      rating: (field5 as num?)?.toInt(),
      createdAt: field6 as DateTime,
      updatedAt: field7 as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Record obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.paperId)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.notes)
      ..writeByte(4)
      ..write(obj.tags)
      ..writeByte(5)
      ..write(obj.rating)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
