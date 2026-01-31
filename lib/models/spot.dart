import 'package:isar/isar.dart';

part 'spot.g.dart';

@collection
class Spot {
  Id id = Isar.autoIncrement;

  late String name;
  late double lat;
  late double lng;
  late String type;
  late int soloFriendlyScore; // 1-5
  late String comment;
}
