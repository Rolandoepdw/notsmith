import 'package:shared_preferences/shared_preferences.dart';

class AutoSavePreferences {
  static const String _enabledKey = 'autosave_enabled';
  static const String _intervalKey = 'autosave_interval';

  static const bool defaultEnabled = true;
  static const int defaultIntervalSeconds = 30;

  final SharedPreferences _prefs;

  AutoSavePreferences(this._prefs);

  bool get enabled => _prefs.getBool(_enabledKey) ?? defaultEnabled;
  int get intervalSeconds => _prefs.getInt(_intervalKey) ?? defaultIntervalSeconds;

  Future<void> setEnabled(bool value) => _prefs.setBool(_enabledKey, value);
  Future<void> setIntervalSeconds(int value) => _prefs.setInt(_intervalKey, value);
}
