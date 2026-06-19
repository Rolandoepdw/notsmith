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

  @override
  void initState() {
    super.initState();
    _loadApiKey();
  }

  void _loadApiKey() {
    final prefs = context.read<SharedPreferences>();
    final key = prefs.getString('ai_api_key');
    if (key != null && key.isNotEmpty) {
      _apiKeyController.text = key;
      _isConfigured = true;
    }
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Color(0xFF252525),
            child: Icon(Icons.smart_toy, color: Color(0xFF9E9E9E), size: 20),
          ),
          title: const Text('AI Assistant', style: TextStyle(color: Color(0xFFF5F5F5))),
          subtitle: Text(
            _isConfigured ? 'Configured' : 'Not configured',
            style: TextStyle(
              color: _isConfigured ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E),
              fontSize: 12,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E)),
          onTap: () => _showAiSettingsDialog(context),
        ),
      ],
    );
  }

  void _showAiSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('AI Assistant', style: TextStyle(color: Color(0xFFF5F5F5))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _apiKeyController,
              decoration: const InputDecoration(
                labelText: 'DeepSeek API Key',
                labelStyle: TextStyle(color: Color(0xFF9E9E9E)),
                hintText: 'sk-...',
                hintStyle: TextStyle(color: Color(0xFF666666)),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF252525))),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE8754A))),
              ),
              style: const TextStyle(color: Color(0xFFF5F5F5)),
              obscureText: true,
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
        actions: [
          TextButton(
            onPressed: _isTesting ? null : () async {
              setState(() => _isTesting = true);
              try {
                AiService.instance.configure(apiKey: _apiKeyController.text.trim());
                final ok = await AiService.instance.testConnection();
                setState(() {
                  _testResult = ok ? '✓ Connection OK' : '✗ Connection failed';
                  _isTesting = false;
                });
              } catch (e) {
                setState(() {
                  _testResult = '✗ Error: $e';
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
              final key = _apiKeyController.text.trim();
              if (key.isNotEmpty) {
                context.read<SharedPreferences>().setString('ai_api_key', key);
                AiService.instance.configure(apiKey: key);
                setState(() => _isConfigured = true);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save', style: TextStyle(color: Color(0xFFE8754A))),
          ),
        ],
      ),
    );
  }
}
