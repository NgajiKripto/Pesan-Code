// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reference_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReferenceTypeAdapter extends TypeAdapter<ReferenceType> {
  @override
  final int typeId = 3;

  @override
  ReferenceType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ReferenceType.skill;
      case 1:
        return ReferenceType.design;
      default:
        return ReferenceType.skill;
    }
  }

  @override
  void write(BinaryWriter writer, ReferenceType obj) {
    switch (obj) {
      case ReferenceType.skill:
        writer.writeByte(0);
        break;
      case ReferenceType.design:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReferenceTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ReferenceAdapter extends TypeAdapter<Reference> {
  @override
  final int typeId = 4;

  @override
  Reference read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Reference(
      id: fields[0] as String?,
      name: fields[1] as String,
      content: fields[2] as String,
      type: fields[3] as ReferenceType,
    );
  }

  @override
  void write(BinaryWriter writer, Reference obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReferenceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
