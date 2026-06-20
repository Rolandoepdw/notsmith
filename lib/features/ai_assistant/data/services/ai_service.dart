import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Base class for AI providers. Each provider implements its own API call.
abstract class AiProvider {
  String get name;
  String get baseUrl;
  List<AiModel> get models;

  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  });

  Future<bool> testConnection(String apiKey, String model) async {
    try {
      final response = await sendRequest(
        apiKey: apiKey,
        model: model,
        messages: [{'role': 'user', 'content': 'Reply with OK'}],
        maxTokens: 5,
      );
      return response.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}

/// Represents an AI model available from a provider
class AiModel {
  final String id;
  final String displayName;
  final bool isFree;
  final String? description;

  AiModel({
    required this.id,
    required this.displayName,
    this.isFree = false,
    this.description,
  });
}

/// DeepSeek AI Provider
class DeepSeekProvider extends AiProvider {
  @override
  String get name => 'DeepSeek';

  @override
  String get baseUrl => 'https://api.deepseek.com/v1';

  @override
  List<AiModel> get models => [
        AiModel(
          id: 'deepseek-chat',
          displayName: 'DeepSeek Chat (Free)',
          isFree: true,
          description: 'General purpose chat model',
        ),
        AiModel(
          id: 'deepseek-coder',
          displayName: 'DeepSeek Coder',
          isFree: false,
          description: 'Specialized for code generation',
        ),
        AiModel(
          id: 'deepseek-reasoner',
          displayName: 'DeepSeek Reasoner',
          isFree: false,
          description: 'Advanced reasoning model',
        ),
      ];

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    final dio = Dio();
    try {
      final response = await dio.post(
        '$baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 60),
        ),
        data: {
          'model': model,
          'messages': messages,
          'max_tokens': maxTokens,
          'temperature': temperature,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final choices = response.data['choices'] as List?;
        if (choices != null && choices.isNotEmpty) {
          return choices[0]['message']['content'] as String? ?? '';
        }
      }
      throw Exception('Empty response from DeepSeek');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception('Invalid API key. Please check your DeepSeek API key.');
      }
      if (e.response?.statusCode == 429) {
        throw Exception('Rate limit exceeded. Please wait before trying again.');
      }
      if (e.response?.statusCode == 402) {
        throw Exception('Insufficient balance. Please check your DeepSeek account or switch to a free model.');
      }
      throw Exception('DeepSeek request failed: ${e.message}');
    }
  }
}

/// Google Gemini AI Provider (placeholder for future implementation)
class GeminiProvider extends AiProvider {
  @override
  String get name => 'Google Gemini';

  @override
  String get baseUrl => 'https://generativelanguage.googleapis.com/v1beta';

  @override
  List<AiModel> get models => [
        AiModel(
          id: 'gemini-2.0-flash',
          displayName: 'Gemini 2.0 Flash (Free)',
          isFree: true,
          description: 'Fast and efficient model',
        ),
        AiModel(
          id: 'gemini-2.0-pro',
          displayName: 'Gemini 2.0 Pro',
          isFree: false,
          description: 'Advanced reasoning model',
        ),
      ];

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    // TODO: Implement Gemini API
    throw UnimplementedError('Gemini provider coming soon');
  }
}

/// OpenRouter AI Provider (placeholder for future implementation)
class OpenRouterProvider extends AiProvider {
  @override
  String get name => 'OpenRouter';

  @override
  String get baseUrl => 'https://openrouter.ai/api/v1';

  @override
  List<AiModel> get models => [
        AiModel(
          id: 'google/gemini-2.0-flash-001:free',
          displayName: 'Gemini 2.0 Flash (Free)',
          isFree: true,
          description: 'Via OpenRouter',
        ),
        AiModel(
          id: 'anthropic/claude-3.5-sonnet',
          displayName: 'Claude 3.5 Sonnet',
          isFree: false,
          description: 'Via OpenRouter',
        ),
      ];

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    // TODO: Implement OpenRouter API
    throw UnimplementedError('OpenRouter provider coming soon');
  }
}

/// Anthropic Claude AI Provider (placeholder for future implementation)
class AnthropicProvider extends AiProvider {
  @override
  String get name => 'Anthropic';

  @override
  String get baseUrl => 'https://api.anthropic.com/v1';

  @override
  List<AiModel> get models => [
        AiModel(
          id: 'claude-3-5-sonnet-20241022',
          displayName: 'Claude 3.5 Sonnet',
          isFree: false,
          description: 'Latest Claude model',
        ),
        AiModel(
          id: 'claude-3-haiku-20240307',
          displayName: 'Claude 3 Haiku',
          isFree: false,
          description: 'Fast and affordable',
        ),
      ];

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    // TODO: Implement Anthropic API
    throw UnimplementedError('Anthropic provider coming soon');
  }
}

/// Registry of all available AI providers
class AiProviders {
  static final List<AiProvider> all = [
    DeepSeekProvider(),
    GeminiProvider(),
    OpenRouterProvider(),
    AnthropicProvider(),
  ];

  static AiProvider getByName(String name) {
    return all.firstWhere((p) => p.name == name, orElse: () => all.first);
  }

  static AiProvider get deepSeek => all[0];
}

/// Main AI service that routes requests to the selected provider
class AiService {
  static final AiService instance = AiService._();
  AiService._();

  final Dio _dio = Dio();
  String? _apiKey;
  AiProvider _provider = AiProviders.deepSeek;
  String _model = 'deepseek-chat';

  void configure({
    required String apiKey,
    String? providerName,
    String? model,
  }) {
    _apiKey = apiKey;
    if (providerName != null) {
      _provider = AiProviders.getByName(providerName);
    }
    if (model != null) {
      _model = model;
    }
  }

  bool get isConfigured => _apiKey != null && _apiKey!.isNotEmpty;
  AiProvider get provider => _provider;
  String get model => _model;

  void setProvider(AiProvider provider) => _provider = provider;
  void setModel(String model) => _model = model;

  List<AiModel> get availableModels => _provider.models;

  String get systemPrompt => '''
You are an AI assistant for Notsmith, a note creation app.
Help the user improve their note content, generate questions, create diagrams, and review quality.
Respond in the same language as the user's content.
Keep responses concise and focused on the user's request.
''';

  Future<AiResponse> sendPrompt({
    required String prompt,
    required String currentContent,
  }) async {
    if (!isConfigured) {
      throw Exception('AI service not configured. Go to Settings → AI Assistant to configure.');
    }

    final messages = [
      {'role': 'system', 'content': systemPrompt},
      {
        'role': 'user',
        'content': 'Current note content:\n$currentContent\n\nUser request: $prompt'
      },
    ];

    final content = await _provider.sendRequest(
      apiKey: _apiKey!,
      model: _model,
      messages: messages,
    );

    return AiResponse(
      content: content,
      changeDescription: _extractDescription(prompt),
    );
  }

  Future<bool> testConnection() async {
    return _provider.testConnection(_apiKey!, _model);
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
}

@immutable
class AiResponse {
  final String content;
  final String changeDescription;

  const AiResponse({required this.content, required this.changeDescription});
}
