import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/services/storage_service.dart';

void main() {
  late StorageService storageService;
  late String testDir;

  setUpAll(() async {
    testDir = Directory.systemTemp.createTempSync('isar_test').path;
    await StorageService.init(directory: testDir);
    storageService = StorageService();
  });

  tearDownAll(() async {
    final isar = Isar.getInstance();
    if (isar != null && isar.isOpen) {
      await isar.close(deleteFromDisk: true);
    }
  });

  test('Add and Get Spot Test', () async {
    final spot = Spot()
      ..name = 'Test Spot'
      ..lat = 1.0
      ..lng = 2.0
      ..type = '一人食'
      ..soloFriendlyScore = 5
      ..comment = 'Great place';

    await storageService.addSpot(spot);

    final spots = await storageService.getAllSpots();
    expect(spots.length, 1);
    expect(spots[0].name, 'Test Spot');
    expect(spots[0].type, '一人食');
  });
}
