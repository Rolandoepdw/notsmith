import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';

part 'question_dto.freezed.dart';
part 'question_dto.g.dart';

@freezed
abstract class QuestionDto with _$QuestionDto {
  const factory QuestionDto({
    required String id,
    required String lessonId,
    required String type,
    required String prompt,
    String? options,
    required String correctAnswer,
    String? explanationCorrect,
    String? explanationIncorrect,
  }) = _QuestionDto;

  factory QuestionDto.fromJson(Map<String, dynamic> json) =>
      _$QuestionDtoFromJson(json);
}

extension QuestionDtoX on QuestionDto {
  Question toEntity() {
    final optionsList = options != null
        ? (List<String>.from([])) // Parse JSON array
        : <String>[];
    
    if (type == 'multiple_choice') {
      return Question.multipleChoice(
        id: id,
        prompt: prompt,
        options: optionsList,
        correctOptionIndex: int.tryParse(correctAnswer) ?? 0,
        explanationCorrect: explanationCorrect,
        explanationIncorrect: explanationIncorrect,
      );
    }
    return Question.trueFalse(
      id: id,
      prompt: prompt,
      correctAnswer: correctAnswer.toLowerCase() == 'true',
      explanationCorrect: explanationCorrect,
      explanationIncorrect: explanationIncorrect,
    );
  }
}
