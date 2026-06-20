import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';

class AiSettingsWidget extends StatefulWidget {
  const AiSettingsWidget({super.key});

  @override
  State<AiSettingsWidget> createState() => _AiSettingsWidgetState();
}

class _AiSettingsWidgetState extends State<AiSettingsWidget> {
  bool _expanded = false;
  bool _isLoadingModels = false;
  String? _testResult;
  bool _isTesting = false;
  String _activeProvider = 'OpenRouter';
  final Map<String, _ProviderConfig> _configs = {};
  final Map<String, TextEditingController> _apiKeyControllers = {};
  final Map<String, List<AiModel>> _providerModels = {};
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  void _loadAll() {
    final prefs = context.read<SharedPreferences>();
    _activeProvider = prefs.getString('ai_provider') ?? 'OpenRouter';
    for (final p in AiProviders.all) {
      final key = prefs.getString('ai_key_${p.name}') ?? '';
      final model = prefs.getString('ai_model_${p.name}') ?? '';
      _configs[p.name] = _ProviderConfig(apiKey: key, model: model);
      _apiKeyControllers[p.name] = TextEditingController(text: key);
    }
    _initialized = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchModels(_activeProvider));
  }

  @override
  void dispose() {
    for (final c in _apiKeyControllers.values) { c.dispose(); }
    super.dispose();
  }

  Future<void> _fetchModels(String provider) async {
    setState(() => _isLoadingModels = true);
    try {
      final config = _configs[provider]!;
      final providerImpl = AiProviders.getByName(provider);
      // Fetch models with the provider's own API key
      List<AiModel> models;
      if (providerImpl is GeminiProvider) {
        // Gemini needs API key in query param
        final key = config.apiKey;
        if (key.isEmpty) { models = []; }
        else {
          final r = await Dio().get('${providerImpl.baseUrl}/models?key=$key',
            options: Options(sendTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10)));
          if (r.statusCode == 200 && r.data != null) {
            final list = (r.data['models'] as List?) ?? [];
            models = list.map((m) {
              final name = m['name'] as String? ?? '';
              final id = name.startsWith('models/') ? name.substring(7) : name;
              final ctx = m['inputTokenLimit'] as int? ?? 0;
              return AiModel(id: id, displayName: m['displayName'] as String? ?? id,
                isFree: id.contains('flash') && !id.contains('pro'), description: ctx > 0 ? '${(ctx/1000).round()}K ctx' : null);
            }).toList();
          } else { models = []; }
        }
      } else if (providerImpl is DeepSeekProvider) {
        final key = config.apiKey;
        final headers = <String, String>{'Accept': 'application/json'};
        if (key.isNotEmpty) headers['Authorization'] = 'Bearer $key';
        final r = await Dio().get('${providerImpl.baseUrl}/models',
          options: Options(headers: headers, sendTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10)));
        if (r.statusCode == 200 && r.data != null) {
          final list = (r.data['data'] as List?) ?? [];
          models = list.map((m) => AiModel(id: m['id'] as String? ?? '', displayName: m['id'] as String? ?? '', isFree: false)).toList();
        } else { models = []; }
      } else {
        // OpenRouter and others - use service
        AiService.instance.setProvider(providerImpl);
        AiService.instance.configure(apiKey: config.apiKey, providerName: provider, model: config.model);
        models = await AiService.instance.fetchModels();
      }
      // Auto-select: saved > first free > first
      String selected;
      if (config.model.isNotEmpty && models.any((m) => m.id == config.model)) {
        selected = config.model;
      } else if (models.any((m) => m.isFree)) {
        selected = models.firstWhere((m) => m.isFree).id;
      } else {
        selected = models.isNotEmpty ? models.first.id : '';
      }
      if (selected.isNotEmpty) {
        _configs[provider] = config.copyWith(model: selected);
        _saveToPrefs(provider);
      }
      _providerModels[provider] = models;
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('[AI] fetchModels $provider: $e');
    } finally {
      if (mounted) setState(() => _isLoadingModels = false);
    }
  }

  void _saveToPrefs(String provider) {
    final prefs = context.read<SharedPreferences>();
    final config = _configs[provider]!;
    prefs.setString('ai_key_${provider}', config.apiKey);
    prefs.setString('ai_model_${provider}', config.model);
    if (provider == _activeProvider) {
      prefs.setString('ai_provider', provider);
      prefs.setString('ai_model', config.model);
    }
  }

  void _onProviderTap(String provider) {
    if (provider == _activeProvider) return;
    setState(() { _activeProvider = provider; _testResult = null; });
    // Fetch models if not already cached
    if (!_providerModels.containsKey(provider) || _providerModels[provider]!.isEmpty) {
      _fetchModels(provider);
    }
  }

  void _onSave() {
    final provider = _activeProvider;
    final config = _configs[provider]!;
    final apiKey = _apiKeyControllers[provider]!.text.trim();
    _configs[provider] = config.copyWith(apiKey: apiKey);
    _saveToPrefs(provider);
    AiService.instance.configure(apiKey: apiKey, providerName: provider, model: config.model);
    setState(() => _expanded = false);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$provider saved')));
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) return const SizedBox.shrink();
    final config = _configs[_activeProvider]!;
    final isWide = MediaQuery.of(context).size.width > 600;

    return Card(
      color: const Color(0xFF1A1A1A),
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                const Icon(Icons.smart_toy, color: Color(0xFFE8754A), size: 20),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('AI Assistant', style: TextStyle(color: Color(0xFFF5F5F5), fontSize: 16, fontWeight: FontWeight.w600)),
                  Text(config.apiKey.isNotEmpty ? '$_activeProvider · ${config.model}' : 'Tap to configure',
                    style: TextStyle(color: config.apiKey.isNotEmpty ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E), fontSize: 12), overflow: TextOverflow.ellipsis),
                ])),
                if (_isLoadingModels)
                  const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFE8754A)))
                else
                  Icon(_expanded ? Icons.expand_less : Icons.expand_more, color: const Color(0xFF9E9E9E)),
              ]),
            ),
          ),
          if (_expanded) ...[
            const Divider(color: Color(0xFF252525), height: 1),
            Padding(padding: const EdgeInsets.all(16), child: isWide ? _buildWide() : _buildNarrow()),
          ],
        ],
      ),
    );
  }

  Widget _buildWide() => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(flex: 1, child: _buildProviderList()),
    const SizedBox(width: 24),
    Expanded(flex: 2, child: _buildConfig()),
  ]);

  Widget _buildNarrow() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _buildProviderTabs(),
    const SizedBox(height: 16),
    _buildConfig(),
  ]);

  Widget _buildProviderList() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Provider', style: TextStyle(color: Color(0xFFF5F5F5), fontSize: 14, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      ...AiProviders.all.map((p) {
        final isActive = p.name == _activeProvider;
        final cfg = _configs[p.name]!;
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: InkWell(
            onTap: () => _onProviderTap(p.name),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFE8754A).withValues(alpha: 0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: isActive ? const Color(0xFFE8754A) : const Color(0xFF252525)),
              ),
              child: Row(children: [
                Icon(Icons.circle, size: 8, color: isActive ? const Color(0xFFE8754A) : const Color(0xFF666666)),
                const SizedBox(width: 8),
                Expanded(child: Text(p.name, style: TextStyle(color: isActive ? const Color(0xFFE8754A) : const Color(0xFF9E9E9E)))),
                if (cfg.apiKey.isNotEmpty)
                  const Icon(Icons.check_circle, size: 14, color: Color(0xFF4CAF50)),
              ]),
            ),
          ),
        );
      }),
    ]);
  }

  Widget _buildProviderTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: AiProviders.all.map((p) {
        final isActive = p.name == _activeProvider;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(p.name, style: TextStyle(color: isActive ? const Color(0xFF0D0D0D) : const Color(0xFF9E9E9E), fontSize: 12)),
              if (_configs[p.name]!.apiKey.isNotEmpty) ...[
                const SizedBox(width: 4),
                Icon(Icons.check, size: 12, color: isActive ? const Color(0xFF0D0D0D) : const Color(0xFF4CAF50)),
              ],
            ]),
            selected: isActive,
            selectedColor: const Color(0xFFE8754A),
            backgroundColor: const Color(0xFF252525),
            onSelected: (sel) { if (sel) _onProviderTap(p.name); },
          ),
        );
      }).toList()),
    );
  }

  Widget _buildConfig() {
    final config = _configs[_activeProvider]!;
    final models = _providerModels[_activeProvider] ?? [];
    final apiKeyCtrl = _apiKeyControllers[_activeProvider]!;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('API Key for $_activeProvider', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
      const SizedBox(height: 4),
      SizedBox(height: 44, child: TextField(
        controller: apiKeyCtrl,
        decoration: _dec(hint: 'Enter API key'),
        style: const TextStyle(color: Color(0xFFF5F5F5)),
        obscureText: true,
      )),
      const SizedBox(height: 12),
      const Text('Model', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
      const SizedBox(height: 4),
      SizedBox(height: 44, child: DropdownButtonFormField<String>(
        value: models.any((m) => m.id == config.model) ? config.model : null,
        dropdownColor: const Color(0xFF0D0D0D),
        isExpanded: true,
        style: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 13),
        decoration: _dec(),
        items: models.map((m) => DropdownMenuItem(
          value: m.id,
          child: Row(children: [
            Flexible(child: Text(m.displayName, style: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 13), overflow: TextOverflow.ellipsis)),
            if (m.isFree) ...[const SizedBox(width: 4), _freeBadge()],
          ]),
        )).toList(),
        onChanged: (val) {
          if (val != null) {
            _configs[_activeProvider] = config.copyWith(model: val);
            _saveToPrefs(_activeProvider);
            setState(() {});
          }
        },
      )),
      if (models.isNotEmpty)
        Padding(padding: const EdgeInsets.only(top: 4),
          child: Text('${models.length} models · ${models.where((m) => m.isFree).length} free', style: const TextStyle(color: Color(0xFF666666), fontSize: 10))),
      if (_testResult != null) ...[
        const SizedBox(height: 8),
        Text(_testResult!, style: TextStyle(color: _testResult!.contains('OK') ? const Color(0xFF4CAF50) : const Color(0xFFFFB4AB), fontSize: 12)),
      ],
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: OutlinedButton(
          onPressed: _isTesting ? null : _testConnection,
          style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFE8754A))),
          child: _isTesting ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Test', style: TextStyle(color: Color(0xFFE8754A))),
        )),
        const SizedBox(width: 12),
        Expanded(child: ElevatedButton(
          onPressed: _onSave,
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE8754A)),
          child: const Text('Save', style: TextStyle(color: Color(0xFF0D0D0D))),
        )),
      ]),
    ]);
  }

  Future<void> _testConnection() async {
    final config = _configs[_activeProvider]!;
    final apiKey = _apiKeyControllers[_activeProvider]!.text.trim();
    if (apiKey.isEmpty) { setState(() => _testResult = '✗ Enter API key'); return; }
    setState(() { _isTesting = true; _testResult = null; });
    try {
      AiService.instance.configure(apiKey: apiKey, providerName: _activeProvider, model: config.model);
      final ok = await AiService.instance.testConnection();
      setState(() { _testResult = ok ? '✓ $_activeProvider OK' : '✗ Failed'; _isTesting = false; });
    } catch (e) { setState(() { _testResult = '✗ ${e.toString().replaceAll('Exception: ', '')}'; _isTesting = false; }); }
  }

  Widget _freeBadge() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    decoration: BoxDecoration(color: const Color(0xFF4CAF50).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
    child: const Text('FREE', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 9, fontWeight: FontWeight.w700)),
  );

  InputDecoration _dec({String? hint}) => InputDecoration(
    hintText: hint, hintStyle: const TextStyle(color: Color(0xFF666666)),
    border: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
    enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
    focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFFE8754A)), borderRadius: BorderRadius.circular(8)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  );
}

class _ProviderConfig {
  final String apiKey;
  final String model;
  _ProviderConfig({required this.apiKey, required this.model});
  _ProviderConfig copyWith({String? apiKey, String? model}) => _ProviderConfig(apiKey: apiKey ?? this.apiKey, model: model ?? this.model);
}
