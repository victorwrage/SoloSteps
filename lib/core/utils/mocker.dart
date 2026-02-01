import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/services/storage_service.dart';

class Mocker {
  static Future<void> seedIfEmpty({double? userLat, double? userLng}) async {
    final storageService = StorageService();
    final spots = await storageService.getAllSpots();
    if (spots.isEmpty) {
      final lat = userLat ?? 39.9042;
      final lng = userLng ?? 116.4074;

      final mockSpots = [
        _createSpot('深夜食堂', lat + 0.001, lng + 0.001, '一人食', 5, '极佳的独处氛围'),
        _createSpot('静谧书咖', lat - 0.001, lng + 0.002, '宝藏点', 4, '适合发呆'),
        _createSpot('孤独拉面', lat + 0.002, lng - 0.001, '一人食', 5, '味道纯正'),
        _createSpot('半山亭', lat - 0.002, lng - 0.002, '宝藏点', 5, '俯瞰城市夜景'),
        _createSpot('巷子里的居酒屋', lat + 0.003, lng + 0.001, '一人食', 4, '老板话很少'),
      ];
      for (var spot in mockSpots) {
        await storageService.addSpot(spot);
      }
    }
  }

  static Spot _createSpot(String name, double lat, double lng, String type,
      int score, String comment) {
    return Spot()
      ..name = name
      ..lat = lat
      ..lng = lng
      ..type = type
      ..soloFriendlyScore = score
      ..comment = comment;
  }
}
