import 'package:hive/hive.dart';

import '../models/purchase.dart';


class PurchaseAdapter extends TypeAdapter<Purchase> {
  @override
  final typeId = 0; // Уникальный ID для адаптера

  @override
  Purchase read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    };
    return Purchase(
      id: fields[0] as String,
      name: fields[1] as String,
      amount: fields[2] as double,
      date: DateTime.fromMillisecondsSinceEpoch(fields[3] as int),
      category: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Purchase obj) {
    writer
      ..writeByte(5) // Количество полей
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.amount)
      ..writeByte(3)
      ..write(obj.date.millisecondsSinceEpoch)
      ..writeByte(4)
      ..write(obj.category);
  }

  @override
  int get hashCode => runtimeType.hashCode;
}
