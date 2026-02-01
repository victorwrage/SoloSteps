import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/models/plan.dart';

class StorageService {
  static late Isar _isar;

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
  Future<void> addSpot(Spot spot) async {
    await _isar.writeTxn(() async {
      await _isar.spots.put(spot);
    });
  }

  Future<List<Spot>> getAllSpots() async {
    return await _isar.spots.where().findAll();
  }

  Future<void> deleteSpot(Id id) async {
    await _isar.writeTxn(() async {
      await _isar.spots.delete(id);
    });
  }

  // Plan CRUD
  Future<void> addPlan(Plan plan) async {
    await _isar.writeTxn(() async {
      await _isar.plans.put(plan);
    });
  }

  Future<List<Plan>> getAllPlans() async {
    return await _isar.plans.where().sortByDateDesc().findAll();
  }
}
