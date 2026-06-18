import 'package:injectable/injectable.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';

@module
abstract class EditorModule {
  @singleton
  MarkdownConverter get markdownConverter {
    final converter = MarkdownConverter.instance;
    converter.init();
    return converter;
  }

  @injectable
  EditorCubit editorCubit(
    GetLessonByIdUseCase getLessonById,
    SaveLessonUseCase saveLesson,
    MarkdownConverter converter,
    AutoSavePreferences autoSavePrefs,
  ) =>
      EditorCubit(
        getLessonById: getLessonById,
        saveLesson: saveLesson,
        converter: converter,
        autoSavePrefs: autoSavePrefs,
      );
}
