// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'belm_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BelmModelAdapter extends TypeAdapter<BelmModel> {
  @override
  final int typeId = 0;

  @override
  BelmModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BelmModel(
      id: fields[0] as String,
      name: fields[1] as String,
      timeBelmModel: (fields[2] as List).cast<TimeBelmModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, BelmModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.timeBelmModel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BelmModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
