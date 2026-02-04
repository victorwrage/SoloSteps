import '../../services/storage_service.dart';
import '../../models/spot.dart';

class Mocker {
  static Future<void> generateInitialDataIfEmpty() async {
    final storageService = StorageService();
    final spots = await storageService.getAllSpots();

    if (spots.isEmpty) {
      // Mock current location (e.g., Hangzhou)
      const double currentLat = 30.2741;
      const double currentLng = 120.1551;

      final mockSpots = [
        _createSpot('寂静咖啡馆', currentLat + 0.001, currentLng + 0.002, '一人食', 5),
        _createSpot('角落面屋', currentLat - 0.002, currentLng + 0.001, '一人食', 4),
        _createSpot('云端书店', currentLat + 0.003, currentLng - 0.001, '宝藏点', 5),
        _createSpot('秘密花园', currentLat - 0.001, currentLng - 0.002, '宝藏点', 4),
        _createSpot('深夜食堂', currentLat + 0.002, currentLng - 0.003, '一人食', 5),
      ];

      for (final spot in mockSpots) {
        await storageService.addSpot(spot);
      }
    }
  }

  static Spot _createSpot(String name, double lat, double lng, String type, int score) {
    return Spot()
      ..name = name
      ..lat = lat
      ..lng = lng
      ..type = type
      ..soloFriendlyScore = score
      ..comment = '系统自动推荐的独旅好去处';
  }
}
