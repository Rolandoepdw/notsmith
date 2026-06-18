import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';

@module
abstract class CoreModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  AutoSavePreferences autoSavePreferences(SharedPreferences prefs) =>
      AutoSavePreferences(prefs);
}
