import 'package:dio/dio.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/models/plan.dart';
import 'package:solo_steps/services/storage_service.dart';

class AIService {
  final Dio _dio = Dio();
  final StorageService _storageService = StorageService();

  Future<String> generateTripPlan(String location, List<String> spots) async {
    final baseUrl = EnvManager.aiBaseUrl;
    final key = EnvManager.aiKey;

    final prompt =
        "我是一个独旅者，目前在$location，我的本地收藏点有${spots.join('、')}，请为我生成一个避开人群的下午路线。";

    try {
      final response = await _dio.post(
        '$baseUrl/chat/completions',
        options: Options(headers: {
          'Authorization': 'Bearer $key',
          'Content-Type': 'application/json',
        }),
        data: {
          'model': 'glm-4', // Using a generic or common model name, or should I use gpt-3.5-turbo?
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
        },
      );

      final content =
          response.data['choices'][0]['message']['content'] as String;

      final plan = Plan()
        ..date = DateTime.now()
        ..aiContent = content;

      await _storageService.addPlan(plan);

      return content;
    } catch (e) {
      throw Exception('AI generation failed: $e');
    }
  }
}
