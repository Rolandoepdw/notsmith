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
You are an AI assistant for Notsmith, a note creation app.
Help the user improve their note content, generate questions, create diagrams, and review quality.
Respond in the same language as the user's content.
Keep responses concise and focused on the user's request.
''';

    final userMessage = '''Current note content:
$currentContent

User request: $prompt''';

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
          'temperature': 0.7,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final choices = response.data['choices'] as List?;
        if (choices != null && choices.isNotEmpty) {
          final content = choices[0]['message']['content'] as String? ?? '';
          return AiResponse(
            content: content,
            changeDescription: _extractDescription(prompt),
          );
        }
      }

      throw Exception('Empty response from AI service');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception('Invalid API key. Please check your DeepSeek API key in Settings.');
      }
      if (e.response?.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please wait before trying again.');
      }
      if (e.response?.statusCode == 402) {
        throw Exception('Insufficient balance. Please check your DeepSeek account.');
      }
      throw Exception('AI request failed: ${e.message}');
    }
  }

  String _extractDescription(String prompt) {
    final lower = prompt.toLowerCase();
    if (lower.contains('question') || lower.contains('pregunta')) return 'Generated questions';
    if (lower.contains('improve') || lower.contains('mejorar')) return 'Improved content';
    if (lower.contains('diagram') || lower.contains('mermaid')) return 'Added diagram';
    if (lower.contains('review') || lower.contains('revisar')) return 'Quality review';
    if (lower.contains('summarize') || lower.contains('resumir')) return 'Summary';
    if (lower.contains('translate') || lower.contains('traducir')) return 'Translation';
    if (lower.contains('explain') || lower.contains('explicar')) return 'Explanation';
    return 'AI suggestion';
  }

  Future<bool> testConnection() async {
    if (!isConfigured) return false;
    try {
      final response = await _dio.post(
        '$_baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $_apiKey',
            'Content-Type': 'application/json',
          },
          sendTimeout: const Duration(seconds: 15),
        ),
        data: {
          'model': 'deepseek-chat',
          'messages': [
            {'role': 'user', 'content': 'Reply with OK'},
          ],
          'max_tokens': 5,
        },
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}

@immutable
class AiResponse {
  final String content;
  final String changeDescription;

  const AiResponse({required this.content, required this.changeDescription});
}
