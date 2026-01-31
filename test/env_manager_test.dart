import 'package:flutter_test/flutter_test.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';

void main() {
  test('EnvManager loads variables correctly', () async {
    dotenv.testLoad(fileInput: 'AMAP_KEY=test_amap_key\nAI_KEY=test_ai_key\nAI_BASE_URL=https://api.test.com');

    expect(EnvManager.amapKey, 'test_amap_key');
    expect(EnvManager.aiKey, 'test_ai_key');
    expect(EnvManager.aiBaseUrl, 'https://api.test.com');
  });
}
