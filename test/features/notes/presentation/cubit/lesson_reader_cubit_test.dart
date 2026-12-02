import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart';

class MockGetNoteByIdUseCase extends Mock implements GetNoteByIdUseCase {}

class MockProgressRepository extends Mock implements ProgressRepository {}

class NoteFake extends Fake implements Note {}

class ProgressFake extends Fake implements Progress {}

void main() {
  group('NoteReaderCubit', () {
    late MockGetNoteByIdUseCase mockGetNoteById;
    late MockProgressRepository mockProgressRepository;
    late NoteReaderCubit cubit;

    setUpAll(() {
      registerFallbackValue(NoteFake());
      registerFallbackValue(ProgressFake());
    });

    setUp(() {
      mockGetNoteById = MockGetNoteByIdUseCase();
      mockProgressRepository = MockProgressRepository();
      when(() => mockProgressRepository.save(any())).thenAnswer((_) async {});
      cubit = NoteReaderCubit(
        getNoteById: mockGetNoteById,
        progressRepository: mockProgressRepository,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is loading', () {
      expect(cubit.state.status, ReaderStatus.loading);
      expect(cubit.state.note, null);
      expect(cubit.state.answers, isEmpty);
      expect(cubit.state.totalQuestions, 0);
      expect(cubit.state.isCompleted, false);
    });

    group('loadNote', () {
      test('emits active with note when found', () async {
        final note = Note(
          id: '1',
          title: 'Test Note',
          contentMd: 'Content',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);

        await cubit.loadNote('1');

        expect(cubit.state.status, ReaderStatus.active);
        expect(cubit.state.note, note);
        expect(cubit.state.totalQuestions, 0);
      });

      test('emits error when note not found', () async {
        when(() => mockGetNoteById('999')).thenAnswer((_) async => null);

        await cubit.loadNote('999');

        expect(cubit.state.status, ReaderStatus.error);
        expect(cubit.state.error, 'Note not found');
      });

      test('emits error when use case throws', () async {
        when(() => mockGetNoteById('1')).thenThrow(Exception('DB error'));

        await cubit.loadNote('1');

        expect(cubit.state.status, ReaderStatus.error);
        expect(cubit.state.error, contains('DB error'));
      });
    });

    group('answerQuestion', () {
      test('records answer', () async {
        final note = Note(
          id: '1',
          title: 'Test',
          contentMd: 'Content',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);
        await cubit.loadNote('1');

        cubit.answerQuestion('q1', 0);

        expect(cubit.state.answers['q1'], 0);
        expect(cubit.state.answers.length, 1);
      });

      test('marks completed when all questions answered', () async {
        final note = Note(
          id: '1',
          title: 'Test',
          contentMd: 'Content',
          questions: [
            const Question.multipleChoice(
              id: 'q1',
              prompt: 'Q1',
              options: ['A', 'B'],
              correctOptionIndex: 0,
            ),
          ],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);
        await cubit.loadNote('1');

        cubit.answerQuestion('q1', 1);

        expect(cubit.state.answers.containsKey('q1'), true);
        expect(cubit.state.isCompleted, isTrue);
        await Future<void>.delayed(Duration.zero);
        verify(() => mockProgressRepository.save(any())).called(1);
      });

      test('never decreases reading progress', () async {
        final note = Note(
          id: '1',
          title: 'Test',
          contentMd: 'Content',
          progress: const Progress(
            noteId: '1',
            questionsAnswered: 80,
            totalQuestions: 100,
          ),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);
        await cubit.loadNote('1');
        await cubit.saveProgress(readingProgress: 30);

        final saved =
            verify(
                  () => mockProgressRepository.save(captureAny()),
                ).captured.last
                as Progress;
        expect(saved.questionsAnswered, 80);
      });

      test('keeps last position separate from read progress', () async {
        final note = Note(
          id: '1',
          title: 'Test',
          contentMd: 'Content',
          progress: const Progress(
            noteId: '1',
            questionsAnswered: 70,
            totalQuestions: 100,
            readingPosition: 50,
          ),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);
        await cubit.loadNote('1');
        expect(cubit.readingProgress, 70);
        expect(cubit.readingPosition, 50);

        await cubit.saveProgress(readingPosition: 30);

        final saved =
            verify(
                  () => mockProgressRepository.save(captureAny()),
                ).captured.last
                as Progress;
        expect(saved.questionsAnswered, 70);
        expect(saved.readingPosition, 30);
      });

      test('restores saved progress on load', () async {
        final note = Note(
          id: '1',
          title: 'Test',
          contentMd: 'Content',
          questions: [
            const Question.multipleChoice(
              id: 'q1',
              prompt: 'Q1',
              options: ['A', 'B'],
              correctOptionIndex: 0,
            ),
            const Question.multipleChoice(
              id: 'q2',
              prompt: 'Q2',
              options: ['A', 'B'],
              correctOptionIndex: 1,
            ),
          ],
          progress: const Progress(
            noteId: '1',
            questionsAnswered: 1,
            totalQuestions: 2,
          ),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        when(() => mockGetNoteById('1')).thenAnswer((_) async => note);
        await cubit.loadNote('1');

        expect(cubit.state.totalQuestions, 2);
        expect(cubit.state.answers.length, 1);
        expect(cubit.state.answers.containsKey('q1'), isTrue);
      });
    });
  });
}
