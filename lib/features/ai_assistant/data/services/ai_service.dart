import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class AiProvider {
  String get name;
  String get baseUrl;
  Future<List<AiModel>> fetchModels();
  Future<String> sendRequest({required String apiKey, required String model, required List<Map<String, String>> messages, int maxTokens = 2000, double temperature = 0.7});
  Future<bool> testConnection(String apiKey, String model) async {
    try {
      final r = await sendRequest(apiKey: apiKey, model: model, messages: [{'role': 'user', 'content': 'OK'}], maxTokens: 5);
      return r.isNotEmpty;
    } catch (_) { return false; }
  }
}

class AiModel {
  final String id;
  final String displayName;
  final bool isFree;
  final String? description;
  AiModel({required this.id, required this.displayName, this.isFree = false, this.description});
}

class DeepSeekProvider extends AiProvider {
  @override String get name => 'DeepSeek';
  @override String get baseUrl => 'https://api.deepseek.com/v1';
  List<AiModel>? _cached;

  @override Future<List<AiModel>> fetchModels() async {
    if (_cached != null) return _cached!;
    try {
      final apiKey = AiService.instance.apiKey;
      final headers = <String, String>{'Accept': 'application/json'};
      if (apiKey != null && apiKey.isNotEmpty) headers['Authorization'] = 'Bearer $apiKey';
      final r = await Dio().get('$baseUrl/models', options: Options(headers: headers, sendTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10)));
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['data'] as List?) ?? [];
        _cached = list.map((m) {
          final id = m['id'] as String? ?? '';
          return AiModel(id: id, displayName: _fmt(id), isFree: false, description: m['owned_by'] as String?);
        }).toList();
        return _cached!;
      }
    } catch (e) { debugPrint('[DeepSeek] $e'); }
    return [];
  }

  String _fmt(String id) => id.contains('reasoner') ? 'DeepSeek Reasoner' : id.contains('chat') ? 'DeepSeek Chat' : id.contains('coder') ? 'DeepSeek Coder' : id.split('-').map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');

  @override Future<String> sendRequest({required String apiKey, required String model, required List<Map<String, String>> messages, int maxTokens = 2000, double temperature = 0.7}) async {
    try {
      final r = await Dio().post('$baseUrl/chat/completions', options: Options(headers: {'Authorization': 'Bearer $apiKey', 'Content-Type': 'application/json'}, sendTimeout: const Duration(seconds: 30), receiveTimeout: const Duration(seconds: 60)), data: {'model': model, 'messages': messages, 'max_tokens': maxTokens, 'temperature': temperature});
      if (r.statusCode == 200 && r.data != null) { final c = r.data['choices'] as List?; if (c != null && c.isNotEmpty) return c[0]['message']['content'] as String? ?? ''; }
      throw Exception('Empty');
    } on DioException catch (e) { if (e.response?.statusCode == 401) throw Exception('Invalid key'); if (e.response?.statusCode == 429) throw Exception('Rate limit'); if (e.response?.statusCode == 402) throw Exception('No balance'); throw Exception('Failed: ${e.message}'); }
  }
}

class OpenRouterProvider extends AiProvider {
  @override String get name => 'OpenRouter';
  @override String get baseUrl => 'https://openrouter.ai/api/v1';
  List<AiModel>? _cached;

  @override Future<List<AiModel>> fetchModels() async {
    if (_cached != null) return _cached!;
    try {
      final r = await Dio().get('$baseUrl/models', options: Options(headers: {'Accept': 'application/json'}, sendTimeout: const Duration(seconds: 15), receiveTimeout: const Duration(seconds: 15)));
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['data'] as List?) ?? [];
        _cached = list.map((m) {
          final id = m['id'] as String? ?? '';
          final name = m['name'] as String? ?? id;
          final ctx = m['context_length'] as int? ?? 0;
          final pricing = m['pricing'] as Map<String, dynamic>? ?? {};
          final promptPrice = pricing['prompt'] as String? ?? '0';
          final completionPrice = pricing['completion'] as String? ?? '0';
          final isFree = id.contains(':free') || (promptPrice == '0' && completionPrice == '0');
          return AiModel(id: id, displayName: name, isFree: isFree, description: ctx > 0 ? '${(ctx/1000).round()}K ctx' : null);
        }).toList();
        _cached!.sort((a, b) { if (a.isFree && !b.isFree) return -1; if (!a.isFree && b.isFree) return 1; return a.displayName.compareTo(b.displayName); });
        return _cached!;
      }
    } catch (e) { debugPrint('[OpenRouter] $e'); }
    return [];
  }

  @override Future<String> sendRequest({required String apiKey, required String model, required List<Map<String, String>> messages, int maxTokens = 2000, double temperature = 0.7}) async {
    try {
      final r = await Dio().post('$baseUrl/chat/completions', options: Options(headers: {'Authorization': 'Bearer $apiKey', 'Content-Type': 'application/json', 'HTTP-Referer': 'https://notsmith.app', 'X-Title': 'Notsmith'}, sendTimeout: const Duration(seconds: 30), receiveTimeout: const Duration(seconds: 60)), data: {'model': model, 'messages': messages, 'max_tokens': maxTokens, 'temperature': temperature});
      if (r.statusCode == 200 && r.data != null) { final c = r.data['choices'] as List?; if (c != null && c.isNotEmpty) return c[0]['message']['content'] as String? ?? ''; }
      throw Exception('Empty');
    } on DioException catch (e) { if (e.response?.statusCode == 401) throw Exception('Invalid key'); if (e.response?.statusCode == 429) throw Exception('Rate limit'); throw Exception('Failed: ${e.message}'); }
  }
}

class GeminiProvider extends AiProvider {
  @override String get name => 'Google Gemini';
  @override String get baseUrl => 'https://generativelanguage.googleapis.com/v1beta';
  List<AiModel>? _cached;

  @override Future<List<AiModel>> fetchModels() async {
    if (_cached != null) return _cached!;
    try {
      final key = AiService.instance.apiKey;
      if (key == null || key.isEmpty) return [];
      final r = await Dio().get('$baseUrl/models?key=$key', options: Options(sendTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10)));
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['models'] as List?) ?? [];
        _cached = list.map((m) {
          final name = m['name'] as String? ?? '';
          final id = name.startsWith('models/') ? name.substring(7) : name;
          final ctx = m['inputTokenLimit'] as int? ?? 0;
          return AiModel(id: id, displayName: m['displayName'] as String? ?? id, isFree: id.contains('flash') && !id.contains('pro'), description: ctx > 0 ? '${(ctx/1000).round()}K ctx' : null);
        }).toList();
        _cached!.sort((a, b) { if (a.isFree && !b.isFree) return -1; if (!a.isFree && b.isFree) return 1; return a.displayName.compareTo(b.displayName); });
        return _cached!;
      }
    } catch (e) { debugPrint('[Gemini] $e'); }
    return [];
  }

  @override Future<String> sendRequest({required String apiKey, required String model, required List<Map<String, String>> messages, int maxTokens = 2000, double temperature = 0.7}) async {
    try {
      final contents = messages.map((m) => {'role': m['role'] == 'assistant' ? 'model' : 'user', 'parts': [{'text': m['content']}]}).toList();
      final r = await Dio().post('$baseUrl/models/$model:generateContent?key=$apiKey', options: Options(headers: {'Content-Type': 'application/json'}, sendTimeout: const Duration(seconds: 30), receiveTimeout: const Duration(seconds: 60)), data: {'contents': contents, 'generationConfig': {'maxOutputTokens': maxTokens, 'temperature': temperature}});
      if (r.statusCode == 200 && r.data != null) { final c = r.data['candidates'] as List?; if (c != null && c.isNotEmpty) { final p = c[0]['content']?['parts'] as List?; if (p != null && p.isNotEmpty) return p[0]['text'] as String? ?? ''; } }
      throw Exception('Empty');
    } on DioException catch (e) { if (e.response?.statusCode == 401) throw Exception('Invalid key'); if (e.response?.statusCode == 429) throw Exception('Rate limit'); throw Exception('Failed: ${e.message}'); }
  }
}

class AiProviders {
  static final List<AiProvider> all = [OpenRouterProvider(), DeepSeekProvider(), GeminiProvider()];
  static AiProvider getByName(String name) => all.firstWhere((p) => p.name == name, orElse: () => all.first);
  static AiProvider get openRouter => all[0];
}

class AiService {
  static final AiService instance = AiService._();
  AiService._();

  String? _apiKey;
  AiProvider _provider = AiProviders.openRouter;
  String _model = 'Free Models Router';
  List<AiModel>? _cachedModels;

  String? get apiKey => _apiKey;
  bool get isConfigured => _apiKey != null && _apiKey!.isNotEmpty;
  AiProvider get provider => _provider;
  String get model => _model;
  void setProvider(AiProvider p) => _provider = p;
  void setModel(String m) => _model = m;
  List<AiModel> get availableModels => _cachedModels ?? [];

  void configure({required String apiKey, String? providerName, String? model}) {
    _apiKey = apiKey;
    if (providerName != null) _provider = AiProviders.getByName(providerName);
    if (model != null) _model = model;
  }

  Future<List<AiModel>> fetchModels() async { _cachedModels = await _provider.fetchModels(); return _cachedModels!; }

  Future<AiResponse> sendPrompt({required String prompt, required String currentContent}) async {
    if (!isConfigured) throw Exception('AI not configured');
    final msgs = [{'role': 'system', 'content': 'You are an AI assistant for Notsmith. Help improve note content, generate questions, create diagrams. Respond in the same language.'}, {'role': 'user', 'content': 'Content:\n$currentContent\n\nRequest: $prompt'}];
    final content = await _provider.sendRequest(apiKey: _apiKey!, model: _model, messages: msgs);
    return AiResponse(content: content, changeDescription: 'AI suggestion');
  }

  Future<bool> testConnection() async => _provider.testConnection(_apiKey!, _model);
}

@immutable
class AiResponse {
  final String content;
  final String changeDescription;
  const AiResponse({required this.content, required this.changeDescription});
}
