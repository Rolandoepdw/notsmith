import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';

part 'lesson_reader_cubit.freezed.dart';

@freezed
abstract class LessonReaderState with _$LessonReaderState {
  const factory LessonReaderState({
    @Default(ReaderStatus.loading) ReaderStatus status,
    Lesson? lesson,
    @Default({}) Map<String, dynamic> answers,
    @Default(0) int currentQuestionIndex,
    @Default(0) int totalQuestions,
    @Default(false) bool isCompleted,
    String? error,
  }) = _LessonReaderState;
}

enum ReaderStatus { loading, active, completed, error }

class LessonReaderCubit extends Cubit<LessonReaderState> {
  final GetLessonByIdUseCase _getLessonById;

  LessonReaderCubit({required GetLessonByIdUseCase getLessonById})
      : _getLessonById = getLessonById,
        super(const LessonReaderState());

  Future<void> loadLesson(String id) async {
    emit(state.copyWith(status: ReaderStatus.loading));
    try {
      final lesson = await _getLessonById(id);
      if (lesson != null) {
        emit(state.copyWith(
          status: ReaderStatus.active,
          lesson: lesson,
          totalQuestions: lesson.questions.length,
        ));
      } else {
        emit(state.copyWith(status: ReaderStatus.error, error: 'Lesson not found'));
      }
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[LessonReaderCubit] error: $e\n$stackTrace');
      emit(state.copyWith(status: ReaderStatus.error, error: e.toString()));
    }
  }

  void answerQuestion(String questionId, dynamic answer) {
    final answers = Map<String, dynamic>.from(state.answers);
    answers[questionId] = answer;

    final allAnswered = state.lesson?.questions.every((q) {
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
