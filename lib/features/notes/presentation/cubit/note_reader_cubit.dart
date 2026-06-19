import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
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

  NoteReaderCubit({required GetNoteByIdUseCase getNoteById})
      : _getNoteById = getNoteById,
        super(const NoteReaderState());

  Future<void> loadNote(String id) async {
    emit(state.copyWith(status: ReaderStatus.loading));
    try {
      final note = await _getNoteById(id);
      if (note != null) {
        emit(state.copyWith(
          status: ReaderStatus.active,
          note: note,
          totalQuestions: note.questions.length,
        ));
      } else {
        emit(state.copyWith(status: ReaderStatus.error, error: 'Note not found'));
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

    final allAnswered = state.note?.questions.every((q) {
      final id = q.when(
        multipleChoice: (id, _, __, ___, ____, _____) => id,
        trueFalse: (id, _, __, ___, ____) => id,
      );
      return answers.containsKey(id);
    }) ?? false;

    emit(state.copyWith(
      answers: answers,
      currentQuestionIndex: answers.length,
      isCompleted: allAnswered,
      status: allAnswered ? ReaderStatus.completed : ReaderStatus.active,
    ));
  }
}
