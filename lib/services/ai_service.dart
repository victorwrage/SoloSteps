import 'package:dio/dio.dart';
import '../core/config/env_manager.dart';
import '../models/plan.dart';
import '../models/spot.dart';
import 'storage_service.dart';

class AIService {
  final Dio _dio = Dio();
  final StorageService _storageService = StorageService();

  Future<String> generateTripPlan(String location, List<Spot> spots) async {
    final baseUrl = EnvManager.aiBaseUrl;
    final apiKey = EnvManager.aiKey;

    final spotsInfo = spots.map((s) => '${s.name}(${s.type})').join(', ');
    final prompt = '我是一个独旅者，目前在$location，我的本地收藏点有$spotsInfo，请为我生成一个避开人群的下午路线。';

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
          'model': 'gloss-4b', // Or whatever model is expected, standard is often gpt-3.5-turbo for compat
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
        },
      );

      final content = response.data['choices'][0]['message']['content'] as String;

      // Save to local Plan table
      final plan = Plan()
        ..date = DateTime.now()
        ..aiContent = content;
      await _storageService.addPlan(plan);

      return content;
    } catch (e) {
      throw Exception('Failed to generate trip plan: $e');
    }
  }
}
