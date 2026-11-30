import 'package:injectable/injectable.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';

@module
abstract class EditorModule {
  @singleton
  MarkdownConverter get markdownConverter {
    final converter = MarkdownConverter.instance;
    converter.init();
    return converter;
  }

  @singleton
  AiService get aiService => AiService.instance;

  @injectable
  EditorCubit editorCubit(
    GetNoteByIdUseCase getNoteById,
    SaveNoteUseCase saveNote,
    DeleteNoteUseCase deleteNote,
    MarkdownConverter converter,
    AutoSavePreferences autoSavePrefs,
  ) =>
      EditorCubit(
        getNoteById: getNoteById,
        saveNote: saveNote,
        deleteNote: deleteNote,
        converter: converter,
        autoSavePrefs: autoSavePrefs,
      );

  @injectable
  AiCubit aiCubit(AiService aiService) => AiCubit(aiService: aiService);
}
