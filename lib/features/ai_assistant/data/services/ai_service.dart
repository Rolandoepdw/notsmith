import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_response_formatter.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AiProvider {
  String get name;
  String get baseUrl;
  Future<List<AiModel>> fetchModels(String apiKey);
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  });
  Future<bool> testConnection(String apiKey, String model) async {
    try {
      final r = await sendRequest(
        apiKey: apiKey,
        model: model,
        messages: [
          {'role': 'user', 'content': 'Reply with OK.'},
        ],
        maxTokens: 24,
      );
      return r.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}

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

class DeepSeekProvider extends AiProvider {
  @override
  String get name => 'DeepSeek';
  @override
  String get baseUrl => 'https://api.deepseek.com/v1';
  List<AiModel>? _cached;
  String? _cachedKey;

  static final List<AiModel> _fallback = [
    AiModel(id: 'deepseek-chat', displayName: 'DeepSeek Chat'),
    AiModel(id: 'deepseek-reasoner', displayName: 'DeepSeek Reasoner'),
  ];

  @override
  Future<List<AiModel>> fetchModels(String apiKey) async {
    if (_cached != null && _cachedKey == apiKey) return _cached!;
    try {
      final headers = <String, String>{'Accept': 'application/json'};
      if (apiKey.isNotEmpty) headers['Authorization'] = 'Bearer $apiKey';
      final r = await Dio().get(
        '$baseUrl/models',
        options: Options(
          headers: headers,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['data'] as List?) ?? [];
        final models = list
            .map((m) {
              final id = m['id'] as String? ?? '';
              return AiModel(
                id: id,
                displayName: _fmt(id),
                isFree: false,
                description: m['owned_by'] as String?,
              );
            })
            .where((m) => m.id.isNotEmpty)
            .toList();
        if (models.isNotEmpty) {
          _cachedKey = apiKey;
          _cached = models;
          return models;
        }
      }
    } catch (e) {
      debugPrint('[DeepSeek] $e');
    }
    return _fallback;
  }

  String _fmt(String id) => id.contains('reasoner')
      ? 'DeepSeek Reasoner'
      : id.contains('chat')
      ? 'DeepSeek Chat'
      : id.contains('coder')
      ? 'DeepSeek Coder'
      : id
            .split('-')
            .map(
              (w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}',
            )
            .join(' ');

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    try {
      final r = await Dio().post(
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
      if (r.statusCode == 200 && r.data != null) {
        final c = r.data['choices'] as List?;
        if (c != null && c.isNotEmpty)
          return c[0]['message']['content'] as String? ?? '';
      }
      throw Exception('Empty');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw Exception('Invalid key');
      if (e.response?.statusCode == 429) throw Exception('Rate limit');
      if (e.response?.statusCode == 402) throw Exception('No balance');
      throw Exception('Failed: ${e.message}');
    }
  }
}

class OpenRouterProvider extends AiProvider {
  @override
  String get name => 'OpenRouter';
  @override
  String get baseUrl => 'https://openrouter.ai/api/v1';
  List<AiModel>? _cached;
  String? _cachedKey;

  @override
  Future<List<AiModel>> fetchModels(String apiKey) async {
    if (_cached != null && _cachedKey == apiKey) return _cached!;
    try {
      final headers = <String, String>{'Accept': 'application/json'};
      if (apiKey.isNotEmpty) headers['Authorization'] = 'Bearer $apiKey';
      final r = await Dio().get(
        '$baseUrl/models',
        options: Options(
          headers: headers,
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['data'] as List?) ?? [];
        _cached = list
            .map((m) {
              final id = m['id'] as String? ?? '';
              final name = m['name'] as String? ?? id;
              final ctx = m['context_length'] as int? ?? 0;
              final pricing = m['pricing'] as Map<String, dynamic>? ?? {};
              final promptPrice = pricing['prompt'] as String? ?? '0';
              final completionPrice = pricing['completion'] as String? ?? '0';
              final isFree =
                  id.contains(':free') ||
                  (promptPrice == '0' && completionPrice == '0');
              return AiModel(
                id: id,
                displayName: name,
                isFree: isFree,
                description: ctx > 0 ? '${(ctx / 1000).round()}K ctx' : null,
              );
            })
            .where((m) => m.id.isNotEmpty)
            .toList();
        _cached!.sort((a, b) {
          if (a.isFree && !b.isFree) return -1;
          if (!a.isFree && b.isFree) return 1;
          return a.displayName.compareTo(b.displayName);
        });
        if (_cached!.isNotEmpty) {
          _cachedKey = apiKey;
          return _cached!;
        }
      }
    } catch (e) {
      debugPrint('[OpenRouter] $e');
    }
    return [AiModel(id: 'openrouter/auto', displayName: 'OpenRouter Auto')];
  }

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    try {
      final r = await Dio().post(
        '$baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
            'HTTP-Referer': 'https://notsmith.app',
            'X-Title': 'Notsmith',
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
      if (r.statusCode == 200 && r.data != null) {
        final c = r.data['choices'] as List?;
        if (c != null && c.isNotEmpty)
          return c[0]['message']['content'] as String? ?? '';
      }
      throw Exception('Empty');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw Exception('Invalid key');
      if (e.response?.statusCode == 429) throw Exception('Rate limit');
      throw Exception('Failed: ${e.message}');
    }
  }
}

class GeminiProvider extends AiProvider {
  @override
  String get name => 'Google Gemini';
  @override
  String get baseUrl => 'https://generativelanguage.googleapis.com/v1beta';
  List<AiModel>? _cached;
  String? _cachedKey;

  static final List<AiModel> _fallback = [
    AiModel(id: 'gemini-2.0-flash', displayName: 'Gemini 2.0 Flash'),
    AiModel(id: 'gemini-2.0-flash-lite', displayName: 'Gemini 2.0 Flash Lite'),
  ];

  @override
  Future<List<AiModel>> fetchModels(String apiKey) async {
    if (_cached != null && _cachedKey == apiKey) return _cached!;
    if (apiKey.isEmpty) return [];
    try {
      final key = apiKey;
      final r = await Dio().get(
        '$baseUrl/models?key=$key',
        options: Options(
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['models'] as List?) ?? [];
        _cached = list
            .map((m) {
              final name = m['name'] as String? ?? '';
              final id = name.startsWith('models/') ? name.substring(7) : name;
              final ctx = m['inputTokenLimit'] as int? ?? 0;
              return AiModel(
                id: id,
                displayName: m['displayName'] as String? ?? id,
                isFree: id.contains('flash') && !id.contains('pro'),
                description: ctx > 0 ? '${(ctx / 1000).round()}K ctx' : null,
              );
            })
            .where((m) => m.id.isNotEmpty)
            .toList();
        _cached!.sort((a, b) {
          if (a.isFree && !b.isFree) return -1;
          if (!a.isFree && b.isFree) return 1;
          return a.displayName.compareTo(b.displayName);
        });
        if (_cached!.isNotEmpty) {
          _cachedKey = apiKey;
          return _cached!;
        }
      }
    } catch (e) {
      debugPrint('[Gemini] $e');
    }
    return _fallback;
  }

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    try {
      final contents = messages
          .map(
            (m) => {
              'role': m['role'] == 'assistant' ? 'model' : 'user',
              'parts': [
                {'text': m['content']},
              ],
            },
          )
          .toList();
      final r = await Dio().post(
        '$baseUrl/models/$model:generateContent?key=$apiKey',
        options: Options(
          headers: {'Content-Type': 'application/json'},
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 60),
        ),
        data: {
          'contents': contents,
          'generationConfig': {
            'maxOutputTokens': maxTokens,
            'temperature': temperature,
          },
        },
      );
      if (r.statusCode == 200 && r.data != null) {
        final c = r.data['candidates'] as List?;
        if (c != null && c.isNotEmpty) {
          final p = c[0]['content']?['parts'] as List?;
          if (p != null && p.isNotEmpty) return p[0]['text'] as String? ?? '';
        }
      }
      throw Exception('Empty');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw Exception('Invalid key');
      if (e.response?.statusCode == 429) throw Exception('Rate limit');
      throw Exception('Failed: ${e.message}');
    }
  }
}

class OpenCodeGoProvider extends AiProvider {
  @override
  String get name => 'OpenCode Go';
  @override
  String get baseUrl => 'https://opencode.ai/zen/go/v1';

  static const _chatUrl =
      'https://opencode.ai/inference/go/openai/v1/chat/completions';
  static const _modelsUrl = 'https://opencode.ai/zen/go/v1/models';

  List<AiModel>? _cached;
  String? _cachedKey;
  // Go routes requests by session; keep one stable id for the app process.
  final String _sessionId = DateTime.now().microsecondsSinceEpoch.toRadixString(
    36,
  );

  static final List<AiModel> _fallback = [
    AiModel(id: 'deepseek-v4.1-flash', displayName: 'DeepSeek V4.1 Flash'),
    AiModel(id: 'deepseek-v4-pro', displayName: 'DeepSeek V4 Pro'),
    AiModel(id: 'glm-5.3', displayName: 'GLM-5.3'),
    AiModel(id: 'kimi-k3', displayName: 'Kimi K3'),
  ];

  @override
  Future<List<AiModel>> fetchModels(String apiKey) async {
    if (_cached != null && _cachedKey == apiKey) return _cached!;
    try {
      final headers = <String, String>{'Accept': 'application/json'};
      if (apiKey.isNotEmpty) headers['Authorization'] = 'Bearer $apiKey';
      final r = await Dio().get(
        _modelsUrl,
        options: Options(
          headers: headers,
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      if (r.statusCode == 200 && r.data != null) {
        final list = (r.data['data'] as List?) ?? [];
        final models = <AiModel>[];
        for (final item in list) {
          if (item is! Map) continue;
          // Only keep models this app can call through chat completions.
          final api = item['api'];
          if (api is! Map || api['chat-completions'] == null) continue;
          final id = item['id'] as String? ?? '';
          if (id.isEmpty) continue;
          final limit = item['limit'];
          final context = limit is Map
              ? (limit['context'] as num?)?.toInt()
              : null;
          models.add(
            AiModel(
              id: id,
              displayName: item['name'] as String? ?? id,
              description: context != null && context > 0
                  ? '${(context / 1000).round()}K ctx'
                  : null,
            ),
          );
        }
        if (models.isNotEmpty) {
          _cachedKey = apiKey;
          _cached = models;
          return models;
        }
      }
    } catch (e) {
      debugPrint('[OpenCodeGo] $e');
    }
    return _fallback;
  }

  @override
  Future<bool> testConnection(String apiKey, String model) async {
    if (apiKey.isEmpty || model.isEmpty) return false;

    // Generating a tiny completion is unreliable with reasoning models (they
    // can consume the token budget before producing content). Validate the key
    // and model against the Go catalog instead.
    try {
      final r = await Dio().get(
        _modelsUrl,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Accept': 'application/json',
          },
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      if (r.statusCode != 200 || r.data == null) return false;
      final list = (r.data['data'] as List?) ?? [];
      return list.any((item) => item is Map && item['id'] == model);
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String> sendRequest({
    required String apiKey,
    required String model,
    required List<Map<String, String>> messages,
    int maxTokens = 2000,
    double temperature = 0.7,
  }) async {
    try {
      final r = await Dio().post(
        _chatUrl,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
            'x-opencode-session': _sessionId,
          },
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 120),
        ),
        data: {
          'model': model,
          'messages': messages,
          'max_tokens': maxTokens,
          'temperature': temperature,
        },
      );
      if (r.statusCode == 200 && r.data != null) {
        final choices = r.data['choices'] as List?;
        if (choices != null && choices.isNotEmpty) {
          return choices[0]['message']['content'] as String? ?? '';
        }
      }
      throw Exception('Empty response');
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 401) throw Exception('Invalid key');
      if (code == 403) throw Exception('OpenCode Go subscription required');
      if (code == 429) throw Exception('Rate limit');
      throw Exception('Failed: ${e.message}');
    }
  }
}

class AiProviders {
  static final List<AiProvider> all = [
    OpenRouterProvider(),
    DeepSeekProvider(),
    GeminiProvider(),
    OpenCodeGoProvider(),
  ];

  static AiProvider getByName(String name) =>
      all.firstWhere((p) => p.name == name, orElse: () => all.first);

  static AiProvider get openRouter => getByName('OpenRouter');
  static AiProvider get openCodeGo => getByName('OpenCode Go');
}

class AiService {
  static final AiService instance = AiService._();
  AiService._();

  String? _apiKey;
  AiProvider _provider = AiProviders.openRouter;
  String _model = '';
  List<AiModel>? _cachedModels;

  String? get apiKey => _apiKey;
  bool get isConfigured =>
      _apiKey != null && _apiKey!.isNotEmpty && _model.isNotEmpty;
  AiProvider get provider => _provider;
  String get model => _model;
  void setProvider(AiProvider p) => _provider = p;
  void setModel(String m) => _model = m;
  List<AiModel> get availableModels => _cachedModels ?? [];

  void configure({
    required String apiKey,
    String? providerName,
    String? model,
  }) {
    _apiKey = apiKey.isEmpty ? null : apiKey;
    if (providerName != null) _provider = AiProviders.getByName(providerName);
    if (model != null) _model = model;
    _cachedModels = null;
  }

  /// Restores the provider, key and model saved from the Settings screen.
  Future<void> loadFromPrefs(SharedPreferences prefs) async {
    final providerName = prefs.getString('ai_provider');
    if (providerName != null) _provider = AiProviders.getByName(providerName);
    final savedKey =
        prefs.getString('ai_key_${_provider.name}') ??
        prefs.getString('ai_api_key') ??
        '';
    final savedModel =
        prefs.getString('ai_model_${_provider.name}') ??
        prefs.getString('ai_model') ??
        '';
    configure(
      apiKey: savedKey,
      providerName: _provider.name,
      model: savedModel,
    );
  }

  Future<List<AiModel>> fetchModels() async {
    _cachedModels = await _provider.fetchModels(_apiKey ?? '');
    return _cachedModels!;
  }

  Future<AiResponse> sendPrompt({
    required String prompt,
    required String currentContent,
  }) async {
    if (!isConfigured) {
      throw Exception(
        'AI is not configured. Add an API key and select a model in Settings.',
      );
    }
    const systemPrompt = '''
You are the writing assistant inside Notsmith, an app for interactive lessons.

Return only the requested content in valid GitHub-flavored Markdown. Do not add
a preamble such as "Here is the content", do not wrap the whole answer in a
Markdown code fence, and do not escape Markdown punctuation with backslashes.

Formatting rules:
- Headings use "# ", "## ", "### ", with one blank line before and after.
- Lists use "- " or "1. " with every item on its own consecutive line.
- Tables: the header row, the "|---|---|" separator row and every data row must
  be consecutive lines. Every row must be on its own line. NEVER put two rows
  on the same line and NEVER put blank lines inside a table. Example:
  | Capa | Rol |
  |---|---|
  | HTML | Estructura |
  Incorrect: | Capa | Rol | |---|---| | HTML | Estructura |
- Bold uses **text**, italics use *text*, quotes use "> ".
- Code uses fenced blocks with a language: ```dart, ```js, etc.
- Mermaid diagrams use a fenced block: ```mermaid followed by valid Mermaid
  syntax (for example flowchart LR ...).
- Keep a blank line before and after fenced blocks and tables.

Notsmith components (use them only when they fit the request):
- {{question:questionId}} for an interactive question.
- {{mermaid:chartId}} for a diagram stored as a component.
- {{image:assets/images/file.png}} for an image.
- {{audio:assets/audio/file.m4a}} for audio.
Put a component shortcode on its own line, never inside a code fence. Do not
invent asset paths that were not provided.

Response shape:
- Return exactly the artifact the user requested, with no extra sections.
- If the user asks for a diagram, return ONLY one fenced ```mermaid block.
  Do not include an introduction, an explanation, alternative diagrams, or a
  closing summary.
- Do not add alternatives or additional proposals unless the user asks for them.

Respond in the same language as the user.
''';
    final msgs = [
      {'role': 'system', 'content': systemPrompt},
      {
        'role': 'user',
        'content': 'Content:\n$currentContent\n\nRequest: $prompt',
      },
    ];
    final content = await _provider.sendRequest(
      apiKey: _apiKey!,
      model: _model,
      messages: msgs,
    );
    return AiResponse(
      content: AiResponseFormatter.finalize(prompt, content),
      changeDescription: 'AI suggestion',
    );
  }

  Future<bool> testConnection() async {
    if (!isConfigured) return false;
    return _provider.testConnection(_apiKey!, _model);
  }
}

@immutable
class AiResponse {
  final String content;
  final String changeDescription;
  const AiResponse({required this.content, required this.changeDescription});
}
