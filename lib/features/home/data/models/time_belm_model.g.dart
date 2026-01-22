// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_belm_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TimeBelmModelAdapter extends TypeAdapter<TimeBelmModel> {
  @override
  final int typeId = 2;

  @override
  TimeBelmModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TimeBelmModel(
      id: fields[0] as String,
      belmId: fields[1] as String,
      time: fields[2] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, TimeBelmModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.belmId)
      ..writeByte(2)
      ..write(obj.time);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeBelmModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
