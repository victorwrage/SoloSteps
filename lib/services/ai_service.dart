import 'package:dio/dio.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/models/plan.dart';
import 'package:solo_steps/services/storage_service.dart';

class AIService {
  static final Dio _dio = Dio();

  static Future<String> generateItinerary(String location, List<String> spots) async {
    final baseUrl = EnvManager.aiBaseUrl;
    final apiKey = EnvManager.aiKey;

    final prompt = "我是一个独旅者，目前在$location，我的本地收藏点有${spots.join('、')}，请为我生成一个避开人群的下午路线。";

    try {
      final response = await _dio.post(
        '$baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': 'deepseek-ai/DeepSeek-V3', // Default model for SiliconFlow
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
        },
      );

      final content = response.data['choices'][0]['message']['content'] as String;

      // Save to local DB
      final plan = Plan()
        ..date = DateTime.now()
        ..aiContent = content;
      await StorageService.savePlan(plan);

      return content;
    } catch (e) {
      throw Exception('Failed to generate itinerary: $e');
    }
  }
}
