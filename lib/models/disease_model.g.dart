// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disease_model.dart';

class DiseaseAdapter extends TypeAdapter<Disease> {
  @override
  final int typeId = 1;

  @override
  Disease read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Disease(
      id: fields[0] as int,
      name: fields[1] as String,
      nameHi: fields[2] as String,
      nameMr: fields[3] as String,
      affectedCrops: (fields[4] as List).cast<String>(),
      symptoms: (fields[5] as List).cast<String>(),
      cause: fields[6] as String,
      treatment: (fields[7] as List).cast<String>(),
      prevention: (fields[8] as List).cast<String>(),
      imagePath: fields[9] as String,
      severity: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Disease obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.nameHi)
      ..writeByte(3)
      ..write(obj.nameMr)
      ..writeByte(4)
      ..write(obj.affectedCrops)
      ..writeByte(5)
      ..write(obj.symptoms)
      ..writeByte(6)
      ..write(obj.cause)
      ..writeByte(7)
      ..write(obj.treatment)
      ..writeByte(8)
      ..write(obj.prevention)
      ..writeByte(9)
      ..write(obj.imagePath)
      ..writeByte(10)
      ..write(obj.severity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiseaseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
