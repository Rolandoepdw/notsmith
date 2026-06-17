import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AiService {
  static final AiService instance = AiService._();
  AiService._();

  final Dio _dio = Dio();
  String? _apiKey;
  String _baseUrl = 'https://api.deepseek.com/v1';

  void configure({required String apiKey, String? baseUrl}) {
    _apiKey = apiKey;
    if (baseUrl != null) _baseUrl = baseUrl;
  }

  bool get isConfigured => _apiKey != null && _apiKey!.isNotEmpty;

  Future<AiResponse> sendPrompt({
    required String prompt,
    required String currentContent,
    String? model,
  }) async {
    if (!isConfigured) {
      throw Exception('AI service not configured. Call configure() first.');
    }

    final systemPrompt = '''
You are an AI assistant for Notsmith, a lesson creation app.
Help the user improve their lesson content, generate questions, create diagrams, and review quality.
Respond in the same language as the user's content.
''';

    final userMessage = '''
Current lesson content:
$currentContent

User request: $prompt
''';

    try {
      final response = await _dio.post(
        '$_baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $_apiKey',
            'Content-Type': 'application/json',
          },
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 60),
        ),
        data: {
          'model': model ?? 'deepseek-chat',
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
          'max_tokens': 2000,
        },
      );

      final content = response.data['choices'][0]['message']['content'] as String;
      return AiResponse(
        content: content,
        changeDescription: _extractDescription(prompt),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please wait before trying again.');
      }
      throw Exception('AI request failed: ${e.message}');
    }
  }

  String _extractDescription(String prompt) {
    if (prompt.toLowerCase().contains('question')) return 'Generated questions';
    if (prompt.toLowerCase().contains('improve') || prompt.toLowerCase().contains('mejorar')) return 'Improved content';
    if (prompt.toLowerCase().contains('diagram')) return 'Added diagram';
    if (prompt.toLowerCase().contains('review') || prompt.toLowerCase().contains('revisar')) return 'Quality review';
    return 'AI suggestion';
  }
}

class AiResponse {
  final String content;
  final String changeDescription;

  AiResponse({required this.content, required this.changeDescription});
}
