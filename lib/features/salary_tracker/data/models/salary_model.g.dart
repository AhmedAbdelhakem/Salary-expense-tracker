// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SalaryModelAdapter extends TypeAdapter<SalaryModel> {
  @override
  final int typeId = 1;

  @override
  SalaryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SalaryModel(
      id: fields[0] as String,
      amount: fields[1] as double,
      month: fields[2] as DateTime,
      createdAt: fields[3] as DateTime,
      updatedAt: fields[4] as DateTime,
      isRecurring: fields[5] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SalaryModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.amount)
      ..writeByte(2)
      ..write(obj.month)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.updatedAt)
      ..writeByte(5)
      ..write(obj.isRecurring);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SalaryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
