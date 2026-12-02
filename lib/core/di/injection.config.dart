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
import 'package:notsmith/core/di/modules/notes_module.dart' as _i26;
import 'package:notsmith/core/services/autosave_preferences.dart' as _i149;
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart'
    as _i367;
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart'
    as _i926;
import 'package:notsmith/features/auth/data/services/auth_service.dart'
    as _i297;
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart'
    as _i863;
import 'package:notsmith/features/editor/data/services/markdown_converter.dart'
    as _i455;
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart'
    as _i504;
import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart'
    as _i926;
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart'
    as _i245;
import 'package:notsmith/features/notes/data/datasources/question_local_datasource.dart'
    as _i1069;
import 'package:notsmith/features/notes/domain/repositories.dart' as _i185;
import 'package:notsmith/features/notes/domain/use_cases.dart' as _i125;
import 'package:notsmith/features/notes/presentation/cubit/home_cubit.dart'
    as _i112;
import 'package:notsmith/features/notes/presentation/cubit/library_cubit.dart'
    as _i279;
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart'
    as _i336;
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
    final notesModule = _$NotesModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => coreModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i297.AuthService>(() => authModule.authService);
    gh.singleton<_i303.DatabaseHelper>(() => databaseModule.databaseHelper);
    gh.singleton<_i455.MarkdownConverter>(() => editorModule.markdownConverter);
    gh.singleton<_i367.AiService>(() => editorModule.aiService);
    gh.factory<_i863.AuthCubit>(
      () => authModule.authCubit(gh<_i297.AuthService>()),
    );
    gh.factory<_i926.AiCubit>(
      () => editorModule.aiCubit(gh<_i367.AiService>()),
    );
    gh.factory<_i926.NoteLocalDataSource>(
      () => notesModule.noteLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i1069.QuestionLocalDataSource>(
      () => notesModule.questionLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.MermaidLocalDataSource>(
      () => notesModule.mermaidLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.AssetLocalDataSource>(
      () => notesModule.assetLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.ProgressLocalDataSource>(
      () => notesModule.progressLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.CollectionLocalDataSource>(
      () => notesModule.collectionLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.FavoriteLocalDataSource>(
      () => notesModule.favoriteLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i245.TagLocalDataSource>(
      () => notesModule.tagLocalDataSource(gh<_i303.DatabaseHelper>()),
    );
    gh.factory<_i149.AutoSavePreferences>(
      () => coreModule.autoSavePreferences(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i125.ToggleFavoriteUseCase>(
      () => notesModule.toggleFavoriteUseCase(
        gh<_i245.FavoriteLocalDataSource>(),
      ),
    );
    gh.factory<_i185.ProgressRepository>(
      () => notesModule.progressRepository(gh<_i245.ProgressLocalDataSource>()),
    );
    gh.factory<_i185.CollectionRepository>(
      () => notesModule.collectionRepository(
        gh<_i245.CollectionLocalDataSource>(),
      ),
    );
    gh.factory<_i185.NoteRepository>(
      () => notesModule.noteRepository(
        gh<_i926.NoteLocalDataSource>(),
        gh<_i1069.QuestionLocalDataSource>(),
        gh<_i245.MermaidLocalDataSource>(),
        gh<_i245.AssetLocalDataSource>(),
        gh<_i245.ProgressLocalDataSource>(),
        gh<_i245.FavoriteLocalDataSource>(),
        gh<_i245.TagLocalDataSource>(),
      ),
    );
    gh.factory<_i125.GetCollectionsUseCase>(
      () => notesModule.getCollectionsUseCase(gh<_i185.CollectionRepository>()),
    );
    gh.factory<_i125.GetNotesUseCase>(
      () => notesModule.getNotesUseCase(gh<_i185.NoteRepository>()),
    );
    gh.factory<_i125.GetNoteByIdUseCase>(
      () => notesModule.getNoteByIdUseCase(gh<_i185.NoteRepository>()),
    );
    gh.factory<_i125.SaveNoteUseCase>(
      () => notesModule.saveNoteUseCase(gh<_i185.NoteRepository>()),
    );
    gh.factory<_i125.DeleteNoteUseCase>(
      () => notesModule.deleteNoteUseCase(gh<_i185.NoteRepository>()),
    );
    gh.factory<_i125.SearchNotesUseCase>(
      () => notesModule.searchNotesUseCase(gh<_i185.NoteRepository>()),
    );
    gh.factory<_i112.HomeCubit>(
      () => notesModule.homeCubit(
        gh<_i125.GetNotesUseCase>(),
        gh<_i125.GetCollectionsUseCase>(),
        gh<_i125.DeleteNoteUseCase>(),
        gh<_i125.ToggleFavoriteUseCase>(),
      ),
    );
    gh.factory<_i279.LibraryCubit>(
      () => notesModule.libraryCubit(
        gh<_i125.GetNotesUseCase>(),
        gh<_i125.GetCollectionsUseCase>(),
        gh<_i125.DeleteNoteUseCase>(),
        gh<_i125.ToggleFavoriteUseCase>(),
      ),
    );
    gh.factory<_i336.NoteReaderCubit>(
      () => notesModule.noteReaderCubit(
        gh<_i125.GetNoteByIdUseCase>(),
        gh<_i185.ProgressRepository>(),
      ),
    );
    gh.factory<_i504.EditorCubit>(
      () => editorModule.editorCubit(
        gh<_i125.GetNoteByIdUseCase>(),
        gh<_i125.SaveNoteUseCase>(),
        gh<_i125.DeleteNoteUseCase>(),
        gh<_i455.MarkdownConverter>(),
        gh<_i149.AutoSavePreferences>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i140.CoreModule {}

class _$AuthModule extends _i1052.AuthModule {}

class _$DatabaseModule extends _i1065.DatabaseModule {}

class _$EditorModule extends _i67.EditorModule {}

class _$NotesModule extends _i26.NotesModule {}
