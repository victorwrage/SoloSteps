import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/models/plan.dart';

class StorageService {
  static late Isar _isar;

  StorageService._();

  static Future<void> init({String? directory}) async {
    final String path;
    if (directory != null) {
      path = directory;
    } else {
      final dir = await getApplicationDocumentsDirectory();
      path = dir.path;
    }
    _isar = await Isar.open(
      [SpotSchema, PlanSchema],
      directory: path,
    );
  }

  // Spot CRUD
  static Future<void> addSpot(Spot spot) async {
    await _isar.writeTxn(() async {
      await _isar.spots.put(spot);
    });
  }

  static Future<List<Spot>> getAllSpots() async {
    return await _isar.spots.where().findAll();
  }

  static Future<void> deleteSpot(Id id) async {
    await _isar.writeTxn(() async {
      await _isar.spots.delete(id);
    });
  }

  // Plan CRUD
  static Future<void> savePlan(Plan plan) async {
    await _isar.writeTxn(() async {
      await _isar.plans.put(plan);
    });
  }

  static Future<List<Plan>> getAllPlans() async {
    return await _isar.plans.where().sortByDateDesc().findAll();
  }
}
