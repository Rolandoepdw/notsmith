import 'package:freezed_annotation/freezed_annotation.dart';

part 'question.freezed.dart';

@freezed
abstract class Question with _$Question {
  const factory Question.multipleChoice({
    required String id,
    required String prompt,
    required List<String> options,
    required int correctOptionIndex,
    String? explanationCorrect,
    String? explanationIncorrect,
  }) = MultipleChoiceQuestion;

  const factory Question.trueFalse({
    required String id,
    required String prompt,
    required bool correctAnswer,
    String? explanationCorrect,
    String? explanationIncorrect,
  }) = TrueFalseQuestion;
}
