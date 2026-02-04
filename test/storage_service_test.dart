import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPathProvider extends PathProviderPlatform with MockPlatformInterfaceMixin {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    return '.';
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  PathProviderPlatform.instance = MockPathProvider();

  late StorageService storageService;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: false);
    storageService = StorageService();
    await storageService.init();
  });

  tearDownAll(() async {
    await storageService.isar.close(deleteFromDisk: true);
  });

  test('StorageService Add and Get Spot', () async {
    final spot = Spot()
      ..name = 'Service Test Restaurant'
      ..lat = 1.0
      ..lng = 2.0
      ..type = '一人食'
      ..soloFriendlyScore = 5;

    await storageService.addSpot(spot);

    final spots = await storageService.getAllSpots();
    expect(spots.any((s) => s.name == 'Service Test Restaurant'), true);
  });
}
