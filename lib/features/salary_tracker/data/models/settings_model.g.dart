// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsModelAdapter extends TypeAdapter<SettingsModel> {
  @override
  final int typeId = 3;

  @override
  SettingsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingsModel(
      currency: fields[0] as String,
      currencySymbol: fields[1] as String,
      salaryReminderDay: fields[2] as int,
      lowBalanceThreshold: fields[3] as double,
      percentageThreshold: fields[4] as double,
      enableNotifications: fields[5] as bool,
      enableLowBalanceAlerts: fields[6] as bool,
      enableSalaryReminders: fields[7] as bool,
      isDarkMode: fields[8] as bool,
      createdAt: fields[9] as DateTime,
      updatedAt: fields[10] as DateTime,
      userName: fields[11] as String? ?? 'User',
    );
  }

  @override
  void write(BinaryWriter writer, SettingsModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.currency)
      ..writeByte(1)
      ..write(obj.currencySymbol)
      ..writeByte(2)
      ..write(obj.salaryReminderDay)
      ..writeByte(3)
      ..write(obj.lowBalanceThreshold)
      ..writeByte(4)
      ..write(obj.percentageThreshold)
      ..writeByte(5)
      ..write(obj.enableNotifications)
      ..writeByte(6)
      ..write(obj.enableLowBalanceAlerts)
      ..writeByte(7)
      ..write(obj.enableSalaryReminders)
      ..writeByte(8)
      ..write(obj.isDarkMode)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.updatedAt)
      ..writeByte(11)
      ..write(obj.userName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
