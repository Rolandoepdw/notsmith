import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';

part 'note_reader_cubit.freezed.dart';

@freezed
abstract class NoteReaderState with _$NoteReaderState {
  const factory NoteReaderState({
    @Default(ReaderStatus.loading) ReaderStatus status,
    Note? note,
    @Default({}) Map<String, dynamic> answers,
    @Default(0) int currentQuestionIndex,
    @Default(0) int totalQuestions,
    @Default(false) bool isCompleted,
    String? error,
  }) = _NoteReaderState;
}

enum ReaderStatus { loading, active, completed, error }

class NoteReaderCubit extends Cubit<NoteReaderState> {
  final GetNoteByIdUseCase _getNoteById;
  final ProgressRepository _progressRepository;
  int _readingProgress = 0;
  int _readingPosition = 0;

  NoteReaderCubit({
    required GetNoteByIdUseCase getNoteById,
    required ProgressRepository progressRepository,
  }) : _getNoteById = getNoteById,
       _progressRepository = progressRepository,
       super(const NoteReaderState());

  /// Highest percentage of the note that has been read (never decreases).
  int get readingProgress => _readingProgress;

  /// Last scroll position as a percentage (can move backwards).
  int get readingPosition => _readingPosition;

  Future<void> loadNote(String id) async {
    emit(state.copyWith(status: ReaderStatus.loading));
    try {
      final note = await _getNoteById(id);
      if (note != null) {
        final total = note.questions.length;
        _readingProgress = total == 0
            ? (note.progress?.questionsAnswered ?? 0).clamp(0, 100).toInt()
            : 0;
        _readingPosition = (note.progress?.readingPosition ?? 0)
            .clamp(0, 100)
            .toInt();
        final restoredAnswers = <String, dynamic>{};
        final answered = (note.progress?.questionsAnswered ?? 0).clamp(
          0,
          total,
        );
        for (var i = 0; i < answered; i++) {
          restoredAnswers[_questionId(note.questions[i])] = null;
        }

        emit(
          state.copyWith(
            status: ReaderStatus.active,
            note: note,
            totalQuestions: total,
            answers: restoredAnswers,
            currentQuestionIndex: restoredAnswers.length,
            isCompleted: false,
          ),
        );
      } else {
        emit(
          state.copyWith(status: ReaderStatus.error, error: 'Note not found'),
        );
      }
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[NoteReaderCubit] error: $e\n$stackTrace');
      emit(state.copyWith(status: ReaderStatus.error, error: e.toString()));
    }
  }

  void answerQuestion(String questionId, dynamic answer) {
    final answers = Map<String, dynamic>.from(state.answers);
    answers[questionId] = answer;

    final allAnswered =
        state.note?.questions.every((q) {
          return answers.containsKey(_questionId(q));
        }) ??
        false;

    emit(
      state.copyWith(
        answers: answers,
        currentQuestionIndex: answers.length,
        isCompleted: allAnswered,
        status: allAnswered ? ReaderStatus.completed : ReaderStatus.active,
      ),
    );
    saveProgress();
  }

  String _questionId(Question question) => question.when(
    multipleChoice: (id, _, _, _, _, _) => id,
    trueFalse: (id, _, _, _, _) => id,
  );

  /// Persists question progress, the highest read percentage and the last
  /// scroll position (which may be lower than the read percentage).
  Future<void> saveProgress({
    int? readingProgress,
    int? readingPosition,
  }) async {
    final note = state.note;
    if (note == null) return;
    if (readingProgress != null) {
      final next = readingProgress.clamp(0, 100).toInt();
      if (next > _readingProgress) _readingProgress = next;
    }
    if (readingPosition != null) {
      _readingPosition = readingPosition.clamp(0, 100).toInt();
    }

    final hasQuestions = state.totalQuestions > 0;
    final answered = hasQuestions ? state.answers.length : _readingProgress;
    final total = hasQuestions ? state.totalQuestions : 100;
    final completed = hasQuestions
        ? state.isCompleted
        : _readingProgress >= 100;

    try {
      await _progressRepository.save(
        Progress(
          noteId: note.id,
          questionsAnswered: answered,
          totalQuestions: total,
          completed: completed,
          lastOpenedAt: DateTime.now(),
          readingPosition: _readingPosition,
        ),
      );
    } catch (e) {
      // Progress persistence should never break reading.
      // ignore: avoid_print
      print('[NoteReaderCubit] progress error: $e');
    }
  }
}
