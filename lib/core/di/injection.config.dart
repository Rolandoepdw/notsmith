// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:notsmith/core/database/database_helper.dart' as _i303;
import 'package:notsmith/core/di/modules/core_module.dart' as _i140;
import 'package:notsmith/core/di/modules/database_module.dart' as _i1065;
import 'package:notsmith/core/di/modules/editor_module.dart' as _i67;
import 'package:notsmith/features/editor/data/services/markdown_converter.dart'
    as _i455;
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart'
    as _i504;
import 'package:notsmith/features/lessons/domain/use_cases.dart' as _i931;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final databaseModule = _$DatabaseModule();
    final editorModule = _$EditorModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => coreModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i303.DatabaseHelper>(() => databaseModule.databaseHelper);
    gh.singleton<_i455.MarkdownConverter>(() => editorModule.markdownConverter);
    gh.factory<_i504.EditorCubit>(
      () => editorModule.editorCubit(
        gh<_i931.GetLessonByIdUseCase>(),
        gh<_i931.SaveLessonUseCase>(),
        gh<_i455.MarkdownConverter>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i140.CoreModule {}

class _$DatabaseModule extends _i1065.DatabaseModule {}

class _$EditorModule extends _i67.EditorModule {}
