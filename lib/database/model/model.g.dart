// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DataModelAdapter extends TypeAdapter<DataModel> {
  @override
  final int typeId = 0;

  @override
  DataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DataModel()
      ..totalAmount = fields[0] as double
      ..date = fields[1] as String
      ..numOfPeople = fields[2] as int
      ..percentage = fields[3] as int
      ..perPerson = fields[4] as num
      ..id = fields[5] as int
      ..amount = fields[6] as double
      ..perAmount = fields[7] as num
      ..upPerPerson = fields[8] as num
      ..downPerPerson = fields[9] as num
      ..upTotalServe = fields[10] as num
      ..downTotalServe = fields[11] as num
      ..selected = fields[12] as String;
  }

  @override
  void write(BinaryWriter writer, DataModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.totalAmount)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.numOfPeople)
      ..writeByte(3)
      ..write(obj.percentage)
      ..writeByte(4)
      ..write(obj.perPerson)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.amount)
      ..writeByte(7)
      ..write(obj.perAmount)
      ..writeByte(8)
      ..write(obj.upPerPerson)
      ..writeByte(9)
      ..write(obj.downPerPerson)
      ..writeByte(10)
      ..write(obj.upTotalServe)
      ..writeByte(11)
      ..write(obj.downTotalServe)
      ..writeByte(12)
      ..write(obj.selected);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
