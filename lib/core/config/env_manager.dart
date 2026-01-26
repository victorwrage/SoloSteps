import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvManager {
  EnvManager._();

  static Future<void> load() async {
    await dotenv.load();
  }

  static String get amapKey {
    final key = dotenv.env['AMAP_KEY'];
    if (key == null || key.isEmpty) {
      throw Exception('AMAP_KEY not found in .env file');
    }
    return key;
  }

  static String get aiKey {
    final key = dotenv.env['AI_KEY'];
    if (key == null || key.isEmpty) {
      throw Exception('AI_KEY not found in .env file');
    }
    return key;
  }

  static String get aiBaseUrl {
    final url = dotenv.env['AI_BASE_URL'];
    if (url == null || url.isEmpty) {
      throw Exception('AI_BASE_URL not found in .env file');
    }
    return url;
  }
}
