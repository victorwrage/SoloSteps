import 'package:isar/isar.dart';

part 'spot.g.dart';

@collection
class Spot {
  Id id = Isar.autoIncrement;

  late String name;
  late double lat;
  late double lng;
  late String type; // '一人食' or '宝藏点'
  late int soloFriendlyScore; // 1-5
  String? comment;
}
