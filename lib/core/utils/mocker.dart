import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/models/spot.dart';

class Mocker {
  static Future<void> generateIfEmpty() async {
    final spots = await StorageService.getAllSpots();
    if (spots.isEmpty) {
      final mockSpots = [
        Spot()
          ..name = '深夜食堂'
          ..lat = 30.2741
          ..lng = 120.1551
          ..type = '一人食'
          ..soloFriendlyScore = 5
          ..comment = '非常适合独自一人来的小店',
        Spot()
          ..name = '孤寂书店'
          ..lat = 30.2751
          ..lng = 120.1561
          ..type = '宝藏点'
          ..soloFriendlyScore = 4
          ..comment = '角落里有专门的单人位',
        Spot()
          ..name = '静默公园'
          ..lat = 30.2761
          ..lng = 120.1571
          ..type = '宝藏点'
          ..soloFriendlyScore = 5
          ..comment = '长椅面对湖面，没有人打扰',
        Spot()
          ..name = '单人火锅'
          ..lat = 30.2771
          ..lng = 120.1581
          ..type = '一人食'
          ..soloFriendlyScore = 5
          ..comment = '一人一锅，拒绝尴尬',
        Spot()
          ..name = '角落咖啡'
          ..lat = 30.2781
          ..lng = 120.1591
          ..type = '一人食'
          ..soloFriendlyScore = 4
          ..comment = '老板很安静，音乐很舒服',
      ];

      for (final spot in mockSpots) {
        await StorageService.addSpot(spot);
      }
    }
  }
}
