// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CropAdapter extends TypeAdapter<Crop> {
  @override
  final int typeId = 0;

  @override
  Crop read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Crop(
      id: fields[0] as int,
      name: fields[1] as String,
      nameHi: fields[2] as String,
      nameMr: fields[3] as String,
      scientificName: fields[4] as String,
      category: fields[5] as String,
      season: fields[6] as String,
      sowingMonth: fields[7] as int,
      harvestingMonth: fields[8] as int,
      duration: fields[9] as String,
      soilType: fields[10] as String,
      waterRequirement: fields[11] as String,
      temperature: fields[12] as String,
      fertilizers: (fields[13] as Map).cast<String, String>(),
      spacing: fields[14] as String,
      yield: fields[15] as String,
      diseases: (fields[16] as List).cast<String>(),
      pests: (fields[17] as List).cast<String>(),
      description: fields[18] as String,
      cultivationSteps: (fields[19] as List).cast<String>(),
      imagePath: fields[20] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Crop obj) {
    writer
      ..writeByte(21)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.nameHi)
      ..writeByte(3)
      ..write(obj.nameMr)
      ..writeByte(4)
      ..write(obj.scientificName)
      ..writeByte(5)
      ..write(obj.category)
      ..writeByte(6)
      ..write(obj.season)
      ..writeByte(7)
      ..write(obj.sowingMonth)
      ..writeByte(8)
      ..write(obj.harvestingMonth)
      ..writeByte(9)
      ..write(obj.duration)
      ..writeByte(10)
      ..write(obj.soilType)
      ..writeByte(11)
      ..write(obj.waterRequirement)
      ..writeByte(12)
      ..write(obj.temperature)
      ..writeByte(13)
      ..write(obj.fertilizers)
      ..writeByte(14)
      ..write(obj.spacing)
      ..writeByte(15)
      ..write(obj.yield)
      ..writeByte(16)
      ..write(obj.diseases)
      ..writeByte(17)
      ..write(obj.pests)
      ..writeByte(18)
      ..write(obj.description)
      ..writeByte(19)
      ..write(obj.cultivationSteps)
      ..writeByte(20)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CropAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
