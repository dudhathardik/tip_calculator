import 'package:hive/hive.dart';
import 'package:tips_calc/database/model/model.dart';

class Boxes {
  static Box<DataModel> getRecords() => Hive.box('dataRecords');
}
