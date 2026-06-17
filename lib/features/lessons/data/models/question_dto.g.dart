// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionDto _$QuestionDtoFromJson(Map<String, dynamic> json) => _QuestionDto(
  id: json['id'] as String,
  lessonId: json['lessonId'] as String,
  type: json['type'] as String,
  prompt: json['prompt'] as String,
  options: json['options'] as String?,
  correctAnswer: json['correctAnswer'] as String,
  explanationCorrect: json['explanationCorrect'] as String?,
  explanationIncorrect: json['explanationIncorrect'] as String?,
);

Map<String, dynamic> _$QuestionDtoToJson(_QuestionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lessonId': instance.lessonId,
      'type': instance.type,
      'prompt': instance.prompt,
      'options': instance.options,
      'correctAnswer': instance.correctAnswer,
      'explanationCorrect': instance.explanationCorrect,
      'explanationIncorrect': instance.explanationIncorrect,
    };
