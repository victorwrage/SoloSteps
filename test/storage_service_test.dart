import 'package:flutter_test/flutter_test.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/models/spot.dart';
import 'dart:io';

void main() {
  group('StorageService', () {
    late Directory tempDir;

    setUpAll(() async {
      tempDir = await Directory.systemTemp.createTemp('isar_test');
      await StorageService.init(directory: tempDir.path);
    });

    test('addSpot and getAllSpots', () async {
      final spot = Spot()
        ..name = 'Test Spot'
        ..lat = 1.23
        ..lng = 4.56
        ..type = '一人食'
        ..soloFriendlyScore = 5
        ..comment = 'Great place';

      await StorageService.addSpot(spot);
      final spots = await StorageService.getAllSpots();

      expect(spots.length, 1);
      expect(spots[0].name, 'Test Spot');
    });
  });
}
