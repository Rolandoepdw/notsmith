import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, Document, TextSelection;
import 'package:uuid/uuid.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';

class EditorCubit extends Cubit<EditorFormState> {
  final GetLessonByIdUseCase _getLessonById;
  final SaveLessonUseCase _saveLesson;
  final MarkdownConverter _converter;

  QuillController? _controller;
  Timer? _autoSaveTimer;

  EditorCubit({
    required GetLessonByIdUseCase getLessonById,
    required SaveLessonUseCase saveLesson,
    required MarkdownConverter converter,
  })  : _getLessonById = getLessonById,
        _saveLesson = saveLesson,
        _converter = converter,
        super(const EditorFormState());

  QuillController get controller {
    _controller ??= QuillController.basic();
    return _controller!;
  }

  Future<void> loadLesson(String id) async {
    emit(state.copyWith(status: EditorStatus.loading));
    try {
      final lesson = await _getLessonById(id);
      if (lesson != null) {
        final delta = _converter.markdownToDelta(lesson.contentMd);
        _controller = QuillController(
          document: Document.fromDelta(delta),
          selection: const TextSelection.collapsed(offset: 0),
        );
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
    } catch (e) {
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  void newLesson() {
    _controller = QuillController.basic();
    emit(const EditorFormState(status: EditorStatus.editing));
  }

  void updateTitle(String title) {
    emit(state.copyWith(title: title, isDirty: true));
    _scheduleAutoSave();
  }

  void updateContent() {
    if (_controller == null) return;
    final delta = _controller!.document.toDelta();
    final md = _converter.deltaToMarkdown(delta);
    emit(state.copyWith(contentMd: md, isDirty: true));
    _scheduleAutoSave();
  }

  void togglePreview() {
    emit(state.copyWith(isPreviewMode: !state.isPreviewMode));
  }

  Future<void> save() async {
    if (state.lessonId == null && state.title.isEmpty) return;
    emit(state.copyWith(status: EditorStatus.saving));
    try {
      emit(state.copyWith(status: EditorStatus.saved, isDirty: false));
    } catch (e) {
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  Future<void> export() async {
    // TODO: Implement export as .nsmith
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
    _autoSaveTimer = Timer(const Duration(seconds: 30), () {
      if (state.isDirty) save();
    });
  }

  @override
  Future<void> close() {
    _autoSaveTimer?.cancel();
    _controller?.dispose();
    return super.close();
  }
}
