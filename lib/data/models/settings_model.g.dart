// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsModelAdapter extends TypeAdapter<SettingsModel> {
  @override
  final int typeId = 0;

  @override
  SettingsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingsModel(
      isFirstLaunch: fields[0] as bool,
      currency: fields[1] as String,
      language: fields[2] as String,
      completedOnboarding: fields[3] as bool,
      defaultLaborCost: fields[4] as double?,
      defaultProfitMargin: fields[5] as double?,
      theme: fields[6] as String,
      companyName: fields[7] as String?,
      contactInfo: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SettingsModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.isFirstLaunch)
      ..writeByte(1)
      ..write(obj.currency)
      ..writeByte(2)
      ..write(obj.language)
      ..writeByte(3)
      ..write(obj.completedOnboarding)
      ..writeByte(4)
      ..write(obj.defaultLaborCost)
      ..writeByte(5)
      ..write(obj.defaultProfitMargin)
      ..writeByte(6)
      ..write(obj.theme)
      ..writeByte(7)
      ..write(obj.companyName)
      ..writeByte(8)
      ..write(obj.contactInfo);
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
