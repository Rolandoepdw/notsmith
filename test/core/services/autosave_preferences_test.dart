import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';

void main() {
  group('AutoSavePreferences', () {
    late AutoSavePreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final sp = await SharedPreferences.getInstance();
      prefs = AutoSavePreferences(sp);
    });

    test('default values', () {
      expect(prefs.enabled, true);
      expect(prefs.intervalSeconds, 30);
    });

    test('set enabled', () async {
      await prefs.setEnabled(false);
      expect(prefs.enabled, false);

      await prefs.setEnabled(true);
      expect(prefs.enabled, true);
    });

    test('set interval seconds', () async {
      await prefs.setIntervalSeconds(60);
      expect(prefs.intervalSeconds, 60);

      await prefs.setIntervalSeconds(120);
      expect(prefs.intervalSeconds, 120);
    });

    test('persistence across instances', () async {
      await prefs.setEnabled(false);
      await prefs.setIntervalSeconds(10);

      // Create a new instance with the same SharedPreferences
      final sp = await SharedPreferences.getInstance();
      final prefs2 = AutoSavePreferences(sp);

      expect(prefs2.enabled, false);
      expect(prefs2.intervalSeconds, 10);
    });
  });
}
