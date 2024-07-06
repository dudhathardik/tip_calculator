import 'package:hive/hive.dart';

part 'model.g.dart';

@HiveType(typeId: 0)
class DataModel extends HiveObject {
  @HiveField(0)
  late double totalAmount;

  @HiveField(1)
  late String date;

  @HiveField(2)
  late int numOfPeople;

  @HiveField(3)
  late int percentage;

  @HiveField(4)
  late num perPerson;

  @HiveField(5)
  late int id;

  @HiveField(6)
  late double amount;

  @HiveField(7)
  late num perAmount;

  @HiveField(8)
  late num upPerPerson;

  @HiveField(9)
  late num downPerPerson;

  @HiveField(10)
  late num upTotalServe;

  @HiveField(11)
  late num downTotalServe;

  @HiveField(12)
  late String selected;
}
