import 'package:isar/isar.dart';

part 'plan.g.dart';

@collection
class Plan {
  Id id = Isar.autoIncrement;

  late DateTime date;
  late String aiContent;
}
