import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          return ListView(
            children: [
              // Profile section
              authState.whenOrNull(
                authenticated: (user) => ListTile(
                  leading: CircleAvatar(
                    backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
                    child: user.photoUrl == null ? const Icon(Icons.person) : null,
                  ),
                  title: Text(user.displayName ?? 'User', style: const TextStyle(color: Color(0xFFF5F5F5))),
                  subtitle: Text(user.email, style: const TextStyle(color: Color(0xFF9E9E9E))),
                ),
              ) ??
              ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: const Text('No session', style: TextStyle(color: Color(0xFFF5F5F5))),
                subtitle: const Text('Sign in to sync', style: TextStyle(color: Color(0xFF9E9E9E))),
                trailing: TextButton(
                  onPressed: () => context.go('/login'),
                  child: const Text('Sign In', style: TextStyle(color: Color(0xFFE8754A))),
                ),
              ),
              const Divider(color: Color(0xFF252525)),
              // Preferences
              _SettingsTile(icon: Icons.person, title: 'Account', onTap: () {}),
              _SettingsTile(icon: Icons.palette, title: 'Appearance', subtitle: 'Dark Mode', onTap: () {}),
              _SettingsTile(icon: Icons.notifications, title: 'Notifications', onTap: () {}),
              _SettingsTile(icon: Icons.storage, title: 'Storage', subtitle: '1.2 GB / 5.0 GB', onTap: () {}),
              const Divider(color: Color(0xFF252525)),
              // Auto-save settings
              _AutoSaveSettingsTile(),
              const Divider(color: Color(0xFF252525)),
              // AI Settings
              _AiSettingsTile(),
              const Divider(color: Color(0xFF252525)),
              // Backup
              _SettingsTile(icon: Icons.cloud_upload, title: 'Backup', subtitle: 'Last: Today, 10:42 AM', onTap: () {}),
              _SettingsTile(icon: Icons.cloud_download, title: 'Restore', onTap: () {}),
              const Divider(color: Color(0xFF252525)),
              // Support
              _SettingsTile(icon: Icons.help, title: 'Support & Help', onTap: () {}),
              // Logout
              if (authState.maybeWhen(authenticated: (_) => true, orElse: () => false))
                ListTile(
                  leading: const Icon(Icons.logout, color: Color(0xFFFFB4AB)),
                  title: const Text('Log Out', style: TextStyle(color: Color(0xFFFFB4AB))),
                  onTap: () => context.read<AuthCubit>().signOut(),
                )
              else
                const SizedBox.shrink(),
            ],
          );
        },
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({required this.icon, required this.title, this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFF252525),
        child: Icon(icon, color: const Color(0xFF9E9E9E), size: 20),
      ),
      title: Text(title, style: const TextStyle(color: Color(0xFFF5F5F5))),
      subtitle: subtitle != null ? Text(subtitle!, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)) : null,
      trailing: const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E)),
      onTap: onTap,
    );
  }
}

class _AutoSaveSettingsTile extends StatefulWidget {
  @override
  State<_AutoSaveSettingsTile> createState() => _AutoSaveSettingsTileState();
}

class _AutoSaveSettingsTileState extends State<_AutoSaveSettingsTile> {
  late bool _enabled;
  late int _interval;
  late AutoSavePreferences _prefs;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _prefs = context.read<AutoSavePreferences>();
    _enabled = _prefs.enabled;
    _interval = _prefs.intervalSeconds;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          value: _enabled,
          onChanged: (value) {
            setState(() => _enabled = value);
            _prefs.setEnabled(value);
          },
          title: const Text('Auto-guardado', style: TextStyle(color: Color(0xFFF5F5F5))),
          subtitle: Text(
            _enabled ? 'Cada $_interval segundos' : 'Desactivado',
            style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
          ),
          activeColor: const Color(0xFFE8754A),
        ),
        if (_enabled)
          ListTile(
            title: const Text('Tiempo de auto-guardado', style: TextStyle(color: Color(0xFFF5F5F5))),
            subtitle: Text('$_interval segundos', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
            trailing: DropdownButton<int>(
              value: _interval,
              dropdownColor: const Color(0xFF1A1A1A),
              style: const TextStyle(color: Color(0xFFF5F5F5)),
              items: const [
                DropdownMenuItem(value: 10, child: Text('10s')),
                DropdownMenuItem(value: 30, child: Text('30s')),
                DropdownMenuItem(value: 60, child: Text('60s')),
                DropdownMenuItem(value: 120, child: Text('120s')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _interval = value);
                  _prefs.setIntervalSeconds(value);
                }
              },
            ),
          ),
      ],
    );
  }
}

class _AiSettingsTile extends StatefulWidget {
  @override
  State<_AiSettingsTile> createState() => _AiSettingsTileState();
}

class _AiSettingsTileState extends State<_AiSettingsTile> {
  final _apiKeyController = TextEditingController();
  bool _isConfigured = false;
  bool _isTesting = false;
  String? _testResult;
  String _selectedProvider = 'DeepSeek';
  String _selectedModel = 'deepseek-chat';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    final prefs = context.read<SharedPreferences>();
    final key = prefs.getString('ai_api_key');
    final provider = prefs.getString('ai_provider');
    final model = prefs.getString('ai_model');
    if (key != null && key.isNotEmpty) {
      _apiKeyController.text = key;
      _isConfigured = true;
    }
    if (provider != null) _selectedProvider = provider;
    if (model != null) _selectedModel = model;
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentProvider = AiProviders.getByName(_selectedProvider);
    final models = currentProvider.models;
    // Make sure selected model exists in current provider
    if (models.every((m) => m.id != _selectedModel)) {
      _selectedModel = models.first.id;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Color(0xFF252525),
            child: Icon(Icons.smart_toy, color: Color(0xFF9E9E9E), size: 20),
          ),
          title: const Text('AI Assistant', style: TextStyle(color: Color(0xFFF5F5F5))),
          subtitle: Text(
            _isConfigured ? '$_selectedProvider · $_selectedModel' : 'Not configured',
            style: TextStyle(
              color: _isConfigured ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E),
              fontSize: 12,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E)),
          onTap: () => _showAiSettingsDialog(context, currentProvider, models),
        ),
      ],
    );
  }

  void _showAiSettingsDialog(BuildContext context, AiProvider currentProvider, List<AiModel> models) {
    // Use local state for the dialog so changes don't apply until saved
    final apiKeyCtrl = TextEditingController(text: _apiKeyController.text);
    String providerName = _selectedProvider;
    String modelId = _selectedModel;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final provider = AiProviders.getByName(providerName);
          final providerModels = provider.models;
          if (providerModels.every((m) => m.id != modelId)) {
            modelId = providerModels.first.id;
          }

          return AlertDialog(
            backgroundColor: const Color(0xFF1A1A1A),
            title: const Text('AI Assistant', style: TextStyle(color: Color(0xFFF5F5F5))),
            content: SizedBox(
              width: 400,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Provider selector
                    const Text('Provider', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: providerName,
                      dropdownColor: const Color(0xFF0D0D0D),
                      style: const TextStyle(color: Color(0xFFF5F5F5)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFFE8754A)), borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: AiProviders.all.map((p) {
                        final isImplemented = p.name == 'DeepSeek';
                        return DropdownMenuItem(
                          value: p.name,
                          child: Row(
                            children: [
                              Text(p.name, style: TextStyle(color: isImplemented ? const Color(0xFFF5F5F5) : const Color(0xFF666666))),
                              if (!isImplemented) ...[
                                const SizedBox(width: 8),
                                Text('(coming soon)', style: TextStyle(color: Color(0xFF666666), fontSize: 11)),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setDialogState(() {
                          providerName = val;
                          final newProvider = AiProviders.getByName(val);
                          modelId = newProvider.models.first.id;
                        });
                      },
                    ),
                    const SizedBox(height: 12),

                    // API Key
                    const Text('API Key', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                    const SizedBox(height: 4),
                    TextField(
                      controller: apiKeyCtrl,
                      decoration: InputDecoration(
                        hintText: 'Enter your API key',
                        hintStyle: const TextStyle(color: Color(0xFF666666)),
                        border: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFFE8754A)), borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        suffixIcon: IconButton(
                          icon: Icon(
                            apiKeyCtrl.text.isNotEmpty ? Icons.visibility_off : Icons.visibility,
                            color: const Color(0xFF9E9E9E),
                            size: 18,
                          ),
                          onPressed: () => setDialogState(() {}),
                        ),
                      ),
                      style: const TextStyle(color: Color(0xFFF5F5F5)),
                      obscureText: true,
                    ),
                    const SizedBox(height: 12),

                    // Model selector
                    const Text('Model', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: modelId,
                      dropdownColor: const Color(0xFF0D0D0D),
                      style: const TextStyle(color: Color(0xFFF5F5F5)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF252525)), borderRadius: BorderRadius.circular(8)),
                        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFFE8754A)), borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: providerModels.map((m) {
                        return DropdownMenuItem(
                          value: m.id,
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  m.displayName,
                                  style: const TextStyle(color: Color(0xFFF5F5F5)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (m.isFree) ...[
                                const SizedBox(width: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4CAF50).withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('FREE', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 9, fontWeight: FontWeight.w700)),
                                ),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setDialogState(() => modelId = val);
                      },
                    ),
                    if (_testResult != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _testResult!,
                        style: TextStyle(
                          color: _testResult!.contains('OK') ? const Color(0xFF4CAF50) : const Color(0xFFFFB4AB),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: _isTesting ? null : () async {
                  setDialogState(() => _isTesting = true);
                  try {
                    final service = AiService.instance;
                    service.configure(apiKey: apiKeyCtrl.text.trim(), providerName: providerName, model: modelId);
                    final ok = await service.testConnection();
                    setDialogState(() {
                      _testResult = ok ? '✓ Connection OK' : '✗ Connection failed. Check API key and model.';
                      _isTesting = false;
                    });
                  } catch (e) {
                    setDialogState(() {
                      _testResult = '✗ Error: ${e.toString().replaceAll('Exception: ', '')}';
                      _isTesting = false;
                    });
                  }
                },
                child: _isTesting
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Test', style: TextStyle(color: Color(0xFFE8754A))),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel', style: TextStyle(color: Color(0xFF9E9E9E))),
              ),
              TextButton(
                onPressed: () {
                  final key = apiKeyCtrl.text.trim();
                  final prefs = context.read<SharedPreferences>();
                  if (key.isNotEmpty) {
                    prefs.setString('ai_api_key', key);
                    prefs.setString('ai_provider', providerName);
                    prefs.setString('ai_model', modelId);
                    AiService.instance.configure(apiKey: key, providerName: providerName, model: modelId);
                    setState(() {
                      _isConfigured = true;
                      _selectedProvider = providerName;
                      _selectedModel = modelId;
                    });
                  }
                  Navigator.pop(ctx);
                },
                child: const Text('Save', style: TextStyle(color: Color(0xFFE8754A))),
              ),
            ],
          );
        },
      ),
    );
  }
}
