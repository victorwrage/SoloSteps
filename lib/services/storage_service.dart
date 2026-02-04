import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/spot.dart';
import '../models/plan.dart';

class StorageService {
  late Isar isar;

  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [SpotSchema, PlanSchema],
      directory: dir.path,
    );
  }

  // Spot CRUD
  Future<void> addSpot(Spot spot) async {
    await isar.writeTxn(() async {
      await isar.spots.put(spot);
    });
  }

  Future<List<Spot>> getAllSpots() async {
    return await isar.spots.where().findAll();
  }

  Future<void> deleteSpot(Id id) async {
    await isar.writeTxn(() async {
      await isar.spots.delete(id);
    });
  }

  // Plan CRUD
  Future<void> addPlan(Plan plan) async {
    await isar.writeTxn(() async {
      await isar.plans.put(plan);
    });
  }

  Future<List<Plan>> getAllPlans() async {
    return await isar.plans.where().sortByDateDesc().findAll();
  }
}
