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
import 'package:notsmith/core/di/modules/auth_module.dart' as _i1052;
import 'package:notsmith/core/di/modules/core_module.dart' as _i140;
import 'package:notsmith/core/di/modules/database_module.dart' as _i1065;
import 'package:notsmith/core/di/modules/editor_module.dart' as _i67;
import 'package:notsmith/core/di/modules/lessons_module.dart' as _i560;
import 'package:notsmith/core/services/autosave_preferences.dart' as _i149;
import 'package:notsmith/features/auth/data/services/auth_service.dart'
    as _i297;
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart'
    as _i863;
import 'package:notsmith/features/editor/data/services/markdown_converter.dart'
    as _i455;
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart'
    as _i504;
import 'package:notsmith/features/lessons/data/datasources/lesson_local_datasource.dart'
    as _i920;
import 'package:notsmith/features/lessons/data/datasources/local_datasources.dart'
    as _i261;
import 'package:notsmith/features/lessons/data/datasources/question_local_datasource.dart'
    as _i725;
import 'package:notsmith/features/lessons/domain/repositories.dart' as _i150;
import 'package:notsmith/features/lessons/domain/use_cases.dart' as _i931;
import 'package:notsmith/features/lessons/presentation/cubit/home_cubit.dart'
    as _i425;
import 'package:notsmith/features/lessons/presentation/cubit/lesson_reader_cubit.dart'
    as _i872;
import 'package:notsmith/features/lessons/presentation/cubit/library_cubit.dart'
    as _i637;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final authModule = _$AuthModule();
    final databaseModule = _$DatabaseModule();
    final editorModule = _$EditorModule();
    final lessonsModule = _$LessonsModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => coreModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i297.AuthService>(() => authModule.authService);
    gh.singleton<_i303.DatabaseHelper>(() => databaseModule.databaseHelper);
    gh.singleton<_i455.MarkdownConverter>(() => editorModule.markdownConverter);
    gh.factory<_i863.AuthCubit>(
      () => authModule.authCubit(gh<_i297.AuthService>()),
    );
    gh.factory<_i920.LessonLocalDataSource>(
      () => lessonsModule.lessonLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i725.QuestionLocalDataSource>(
      () => lessonsModule.questionLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.MermaidLocalDataSource>(
      () => lessonsModule.mermaidLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.AssetLocalDataSource>(
      () => lessonsModule.assetLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.ProgressLocalDataSource>(
      () => lessonsModule.progressLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.CollectionLocalDataSource>(
      () => lessonsModule.collectionLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.FavoriteLocalDataSource>(
      () => lessonsModule.favoriteLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i261.TagLocalDataSource>(
      () => lessonsModule.tagLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i149.AutoSavePreferences>(
      () => coreModule.autoSavePreferences(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i931.ToggleFavoriteUseCase>(
      () => lessonsModule.toggleFavoriteUseCase(
        gh<_i261.FavoriteLocalDataSource>(),
      ),
    );
    gh.factory<_i150.ProgressRepository>(
      () =>
          lessonsModule.progressRepository(gh<_i261.ProgressLocalDataSource>()),
    );
    gh.factory<_i150.CollectionRepository>(
      () => lessonsModule.collectionRepository(
        gh<_i261.CollectionLocalDataSource>(),
      ),
    );
    gh.factory<_i150.LessonRepository>(
      () => lessonsModule.lessonRepository(
        gh<_i920.LessonLocalDataSource>(),
        gh<_i725.QuestionLocalDataSource>(),
        gh<_i261.MermaidLocalDataSource>(),
        gh<_i261.AssetLocalDataSource>(),
        gh<_i261.ProgressLocalDataSource>(),
        gh<_i261.FavoriteLocalDataSource>(),
        gh<_i261.TagLocalDataSource>(),
      ),
    );
    gh.factory<_i931.GetLessonsUseCase>(
      () => lessonsModule.getLessonsUseCase(gh<_i150.LessonRepository>()),
    );
    gh.factory<_i931.GetLessonByIdUseCase>(
      () => lessonsModule.getLessonByIdUseCase(gh<_i150.LessonRepository>()),
    );
    gh.factory<_i931.SaveLessonUseCase>(
      () => lessonsModule.saveLessonUseCase(gh<_i150.LessonRepository>()),
    );
    gh.factory<_i931.DeleteLessonUseCase>(
      () => lessonsModule.deleteLessonUseCase(gh<_i150.LessonRepository>()),
    );
    gh.factory<_i931.SearchLessonsUseCase>(
      () => lessonsModule.searchLessonsUseCase(gh<_i150.LessonRepository>()),
    );
    gh.factory<_i931.GetCollectionsUseCase>(
      () =>
          lessonsModule.getCollectionsUseCase(gh<_i150.CollectionRepository>()),
    );
    gh.factory<_i504.EditorCubit>(
      () => editorModule.editorCubit(
        gh<_i931.GetLessonByIdUseCase>(),
        gh<_i931.SaveLessonUseCase>(),
        gh<_i455.MarkdownConverter>(),
        gh<_i149.AutoSavePreferences>(),
      ),
    );
    gh.factory<_i872.LessonReaderCubit>(
      () => lessonsModule.lessonReaderCubit(gh<_i931.GetLessonByIdUseCase>()),
    );
    gh.factory<_i425.HomeCubit>(
      () => lessonsModule.homeCubit(
        gh<_i931.GetLessonsUseCase>(),
        gh<_i931.GetCollectionsUseCase>(),
      ),
    );
    gh.factory<_i637.LibraryCubit>(
      () => lessonsModule.libraryCubit(
        gh<_i931.GetLessonsUseCase>(),
        gh<_i931.GetCollectionsUseCase>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i140.CoreModule {}

class _$AuthModule extends _i1052.AuthModule {}

class _$DatabaseModule extends _i1065.DatabaseModule {}

class _$EditorModule extends _i67.EditorModule {}

class _$LessonsModule extends _i560.LessonsModule {}
