import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, Document, TextSelection;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';

class EditorCubit extends Cubit<EditorFormState> {
  final GetLessonByIdUseCase _getLessonById;
  final SaveLessonUseCase _saveLesson;
  final MarkdownConverter _converter;
  final AutoSavePreferences _autoSavePrefs;

  QuillController? _controller;
  Timer? _autoSaveTimer;

  EditorCubit({
    required GetLessonByIdUseCase getLessonById,
    required SaveLessonUseCase saveLesson,
    required MarkdownConverter converter,
    required AutoSavePreferences autoSavePrefs,
  })  : _getLessonById = getLessonById,
        _saveLesson = saveLesson,
        _converter = converter,
        _autoSavePrefs = autoSavePrefs,
        super(const EditorFormState());

  QuillController get controller {
    if (_controller == null) {
      _controller = QuillController.basic();
      _controller!.addListener(_onContentChanged);
    }
    return _controller!;
  }

  void _onContentChanged() {
    if (_controller == null) return;
    final delta = _controller!.document.toDelta();
    final md = _converter.deltaToMarkdown(delta);
    emit(state.copyWith(contentMd: md, isDirty: true));
    _scheduleAutoSave();
  }

  Future<void> loadLesson(String id) async {
    emit(state.copyWith(status: EditorStatus.loading));
    try {
      final lesson = await _getLessonById(id);
      if (lesson != null) {
        _controller?.removeListener(_onContentChanged);
        final delta = _converter.markdownToDelta(lesson.contentMd);
        _controller = QuillController(
          document: Document.fromDelta(delta),
          selection: const TextSelection.collapsed(offset: 0),
        );
        _controller!.addListener(_onContentChanged);
        emit(state.copyWith(
          status: EditorStatus.editing,
          lessonId: lesson.id,
          title: lesson.title,
          contentMd: lesson.contentMd,
          coverImagePath: lesson.coverImageSrc,
          tags: lesson.tags,
          isDirty: false,
        ));
      }
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[EditorCubit] loadLesson error: $e\n$stackTrace');
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  void newLesson() {
    _controller?.removeListener(_onContentChanged);
    _controller = QuillController.basic();
    _controller!.addListener(_onContentChanged);
    emit(const EditorFormState(status: EditorStatus.editing));
  }

  void updateTitle(String title) {
    emit(state.copyWith(title: title, isDirty: true));
    _scheduleAutoSave();
  }

  void togglePreview() {
    emit(state.copyWith(isPreviewMode: !state.isPreviewMode));
  }

  Future<void> save() async {
    if (state.title.isEmpty) return;
    emit(state.copyWith(status: EditorStatus.saving));
    try {
      final lesson = Lesson(
        id: state.lessonId ?? const Uuid().v4(),
        title: state.title,
        contentMd: state.contentMd,
        coverImageSrc: state.coverImagePath,
        questions: const [],
        mermaidCharts: const {},
        assets: const {},
        tags: state.tags,
        collectionIds: const [],
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _saveLesson(lesson);
      emit(state.copyWith(
        status: EditorStatus.saved,
        lessonId: lesson.id,
        isDirty: false,
      ));
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[EditorCubit] save error: $e\n$stackTrace');
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  void setCoverImage(String? path) {
    emit(state.copyWith(coverImagePath: path, isDirty: true));
    _scheduleAutoSave();
  }

  void setTags(List<String> tags) {
    emit(state.copyWith(tags: tags, isDirty: true));
    _scheduleAutoSave();
  }

  void addTag(String tag) {
    final cleanTag = tag.trim().replaceAll('#', '');
    if (cleanTag.isNotEmpty && !state.tags.contains(cleanTag)) {
      final tags = [...state.tags, cleanTag];
      emit(state.copyWith(tags: tags, isDirty: true));
      _scheduleAutoSave();
    }
  }

  void removeTag(String tag) {
    final tags = [...state.tags]..remove(tag);
    emit(state.copyWith(tags: tags, isDirty: true));
    _scheduleAutoSave();
  }

  void _scheduleAutoSave() {
    _autoSaveTimer?.cancel();
    if (!_autoSavePrefs.enabled) return;
    _autoSaveTimer = Timer(
      Duration(seconds: _autoSavePrefs.intervalSeconds),
      () {
        if (state.isDirty && state.title.isNotEmpty) save();
      },
    );
  }

  @override
  Future<void> close() {
    _autoSaveTimer?.cancel();
    _controller?.removeListener(_onContentChanged);
    _controller?.dispose();
    return super.close();
  }
}
