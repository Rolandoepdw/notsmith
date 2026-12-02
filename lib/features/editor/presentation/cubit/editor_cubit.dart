import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, Document, ChangeSource;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/core/utils/markdown_utils.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';

class EditorCubit extends Cubit<EditorFormState> {
  final GetNoteByIdUseCase _getNoteById;
  final SaveNoteUseCase _saveNote;
  final DeleteNoteUseCase _deleteNote;
  final MarkdownConverter _converter;
  final AutoSavePreferences _autoSavePrefs;

  QuillController? _controller;
  Timer? _autoSaveTimer;

  EditorCubit({
    required GetNoteByIdUseCase getNoteById,
    required SaveNoteUseCase saveNote,
    required DeleteNoteUseCase deleteNote,
    required MarkdownConverter converter,
    required AutoSavePreferences autoSavePrefs,
  }) : _getNoteById = getNoteById,
       _saveNote = saveNote,
       _deleteNote = deleteNote,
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

  Future<void> loadNote(String id) async {
    emit(state.copyWith(status: EditorStatus.loading));
    try {
      final note = await _getNoteById(id);
      if (note != null) {
        _controller?.removeListener(_onContentChanged);
        final contentMd = MarkdownUtils.prepare(note.contentMd);
        final delta = _converter.markdownToDelta(contentMd);
        _controller = QuillController(
          document: Document.fromDelta(delta),
          selection: const TextSelection.collapsed(offset: 0),
        );
        _controller!.addListener(_onContentChanged);
        emit(
          state.copyWith(
            status: EditorStatus.editing,
            noteId: note.id,
            title: note.title,
            contentMd: contentMd,
            coverImagePath: note.coverImageSrc,
            tags: note.tags,
            isDirty: false,
          ),
        );
      }
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[EditorCubit] loadNote error: $e\n$stackTrace');
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  void newNote() {
    _controller?.removeListener(_onContentChanged);
    _controller = QuillController.basic();
    _controller!.addListener(_onContentChanged);
    emit(
      EditorFormState(status: EditorStatus.editing, noteId: const Uuid().v4()),
    );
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
    print('[EditorCubit] save: contentMd=${state.contentMd}');
    print(
      '[EditorCubit] save: assets extracted=${_extractAssets(state.contentMd).length}',
    );
    emit(state.copyWith(status: EditorStatus.saving));
    try {
      final note = Note(
        id: state.noteId ?? const Uuid().v4(),
        title: state.title,
        contentMd: state.contentMd,
        coverImageSrc: state.coverImagePath,
        questions: _extractQuestions(state.contentMd),
        mermaidCharts: _extractMermaidCharts(state.contentMd),
        assets: _extractAssets(state.contentMd),
        tags: state.tags,
        collectionIds: const [],
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _saveNote(note);
      emit(
        state.copyWith(
          status: EditorStatus.saved,
          noteId: note.id,
          isDirty: false,
        ),
      );
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[EditorCubit] save error: $e\n$stackTrace');
      emit(state.copyWith(status: EditorStatus.error, error: e.toString()));
    }
  }

  Future<void> deleteNote() async {
    _autoSaveTimer?.cancel();
    final id = state.noteId;
    if (id != null) {
      await _deleteNote(id);
    }
    emit(state.copyWith(noteId: null, isDirty: false));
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

  /// Insert a shortcode at the current cursor position
  void insertShortcode(String shortcode) {
    if (_controller == null) return;
    final selection = _controller!.selection;
    _controller!.document.insert(selection.baseOffset, shortcode);
    _controller!.updateSelection(
      TextSelection.collapsed(offset: selection.baseOffset + shortcode.length),
      ChangeSource.local,
    );
  }

  /// Replace the entire content with new content (used by AI)
  void replaceContent(String newContent) {
    if (_controller == null) return;
    _controller!.document = Document()..insert(0, newContent);
    _controller!.updateSelection(
      const TextSelection.collapsed(offset: 0),
      ChangeSource.local,
    );
  }

  /// Append content at the end (used by AI)
  void appendContent(String content) {
    if (_controller == null) return;
    final length = _controller!.document.length;
    _controller!.document.insert(length - 1, '\n\n$content');
  }

  /// Extract questions from contentMd shortcodes
  List<Question> _extractQuestions(String contentMd) {
    final questions = <Question>[];
    final regex = RegExp(r'\{\{question:([^}]+)\}\}');
    for (final match in regex.allMatches(contentMd)) {
      final id = match.group(1)!;
      questions.add(
        Question.multipleChoice(
          id: id,
          prompt: 'Question $id',
          options: ['Option A', 'Option B', 'Option C', 'Option D'],
          correctOptionIndex: 0,
        ),
      );
    }
    return questions;
  }

  /// Extract mermaid charts from contentMd shortcodes
  Map<String, String> _extractMermaidCharts(String contentMd) {
    final charts = <String, String>{};
    final regex = RegExp(r'\{\{mermaid:([^}]+)\}\}');
    for (final match in regex.allMatches(contentMd)) {
      final id = match.group(1)!;
      // Try to find the mermaid definition in the content
      // Format: {{mermaid:chartId}} followed by code block or just the ID
      charts[id] = ''; // Will be populated from the actual mermaid definition
    }
    return charts;
  }

  /// Extract assets (images/audio) from contentMd shortcodes
  Map<String, AssetRef> _extractAssets(String contentMd) {
    final assets = <String, AssetRef>{};
    // Remove backslash escapes from Quill (e.g. \{\{ -> {{)
    final cleanMd = contentMd.replaceAll('\\{', '{').replaceAll('\\}', '}');
    final imageRegex = RegExp(r'\{\{image:([^}]+)\}\}');
    final audioRegex = RegExp(r'\{\{audio:([^}]+)\}\}');
    for (final match in imageRegex.allMatches(cleanMd)) {
      final path = match.group(1)!.replaceAll('\\', '');
      print('[extractAssets] found image: $path');
      assets[path] = AssetRef(type: 'image', src: path);
    }
    for (final match in audioRegex.allMatches(cleanMd)) {
      final path = match.group(1)!.replaceAll('\\', '');
      print('[extractAssets] found audio: $path');
      assets[path] = AssetRef(type: 'audio', src: path);
    }
    return assets;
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
