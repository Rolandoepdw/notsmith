import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dart_quill_delta/dart_quill_delta.dart';
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockGetNoteByIdUseCase extends Mock implements GetNoteByIdUseCase {}
class MockSaveNoteUseCase extends Mock implements SaveNoteUseCase {}
class MockDeleteNoteUseCase extends Mock implements DeleteNoteUseCase {}
class MockMarkdownConverter extends Mock implements MarkdownConverter {}

class NoteFake extends Fake implements Note {}

void main() {
  group('EditorCubit', () {
    late MockGetNoteByIdUseCase mockGetNoteById;
    late MockSaveNoteUseCase mockSaveNote;
    late MockDeleteNoteUseCase mockDeleteNote;
    late MockMarkdownConverter mockConverter;
    late AutoSavePreferences autoSavePrefs;
    late EditorCubit cubit;

    setUpAll(() {
      registerFallbackValue(Delta());
      registerFallbackValue(NoteFake());
    });

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final sp = await SharedPreferences.getInstance();
      autoSavePrefs = AutoSavePreferences(sp);

      mockGetNoteById = MockGetNoteByIdUseCase();
      mockSaveNote = MockSaveNoteUseCase();
      mockDeleteNote = MockDeleteNoteUseCase();
      mockConverter = MockMarkdownConverter();

      when(() => mockConverter.markdownToDelta(any())).thenReturn(Delta());
      when(() => mockConverter.deltaToMarkdown(any())).thenReturn('');

      cubit = EditorCubit(
        getNoteById: mockGetNoteById,
        saveNote: mockSaveNote,
        deleteNote: mockDeleteNote,
        converter: mockConverter,
        autoSavePrefs: autoSavePrefs,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is correct', () {
      expect(cubit.state.status, EditorStatus.initial);
      expect(cubit.state.title, '');
      expect(cubit.state.contentMd, '');
      expect(cubit.state.isDirty, false);
    });

    test('updateTitle updates title and marks as dirty', () {
      cubit.updateTitle('New Title');
      expect(cubit.state.title, 'New Title');
      expect(cubit.state.isDirty, true);
    });

    test('save emits saving then saved when title is not empty', () async {
      when(() => mockSaveNote(any())).thenAnswer((_) async {});

      cubit.updateTitle('Test');
      await cubit.save();

      expect(cubit.state.status, EditorStatus.saved);
      expect(cubit.state.isDirty, false);
      verify(() => mockSaveNote(any())).called(1);
    });

    test('save does not save when title is empty', () async {
      cubit.updateTitle('');
      await cubit.save();

      verifyNever(() => mockSaveNote(any()));
    });

    test('setCoverImage sets cover image path and marks as dirty', () {
      cubit.setCoverImage('/path/to/image.png');
      expect(cubit.state.coverImagePath, '/path/to/image.png');
      expect(cubit.state.isDirty, true);
    });

    test('setTags sets tags and marks as dirty', () {
      cubit.setTags(['tag1', 'tag2']);
      expect(cubit.state.tags, ['tag1', 'tag2']);
      expect(cubit.state.isDirty, true);
    });

    test('addTag adds tag and marks as dirty', () {
      cubit.addTag('newtag');
      expect(cubit.state.tags, ['newtag']);
      expect(cubit.state.isDirty, true);
    });

    test('addTag does not add duplicate tag', () {
      cubit.addTag('existing');
      cubit.addTag('existing');
      expect(cubit.state.tags, ['existing']);
    });

    test('removeTag removes tag and marks as dirty', () {
      cubit.setTags(['tag1', 'tag2']);
      cubit.removeTag('tag1');
      expect(cubit.state.tags, ['tag2']);
      expect(cubit.state.isDirty, true);
    });

    test('togglePreview toggles preview mode', () {
      expect(cubit.state.isPreviewMode, false);
      cubit.togglePreview();
      expect(cubit.state.isPreviewMode, true);
      cubit.togglePreview();
      expect(cubit.state.isPreviewMode, false);
    });

    test('insertShortcode inserts text at cursor position', () {
      cubit.controller; // Initialize controller
      cubit.insertShortcode('{{image:test.png}}');
      final doc = cubit.controller.document;
      final text = doc.toPlainText();
      expect(text.contains('{{image:test.png}}'), true);
    });

    test('replaceContent replaces entire document', () {
      cubit.controller; // Initialize controller
      cubit.updateTitle('Test');
      cubit.replaceContent('New AI content here');
      final doc = cubit.controller.document;
      final text = doc.toPlainText();
      expect(text.contains('New AI content here'), true);
    });

    test('deleteNote deletes the current note', () async {
      cubit.newNote();
      final noteId = cubit.state.noteId!;
      when(() => mockDeleteNote(noteId)).thenAnswer((_) async {});

      await cubit.deleteNote();

      verify(() => mockDeleteNote(noteId)).called(1);
    });

    test('appendContent adds text at the end', () {
      cubit.controller; // Initialize controller
      cubit.appendContent('Appended text');
      final doc = cubit.controller.document;
      final text = doc.toPlainText();
      expect(text.contains('Appended text'), true);
    });
  });
}
