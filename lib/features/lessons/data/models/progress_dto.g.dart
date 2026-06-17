// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressDto _$ProgressDtoFromJson(Map<String, dynamic> json) => _ProgressDto(
  lessonId: json['lessonId'] as String,
  questionsAnswered: (json['questionsAnswered'] as num?)?.toInt() ?? 0,
  totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
  completed: json['completed'] as bool? ?? false,
  lastOpenedAt: (json['lastOpenedAt'] as num?)?.toInt(),
  readingTimeSeconds: (json['readingTimeSeconds'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ProgressDtoToJson(_ProgressDto instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'questionsAnswered': instance.questionsAnswered,
      'totalQuestions': instance.totalQuestions,
      'completed': instance.completed,
      'lastOpenedAt': instance.lastOpenedAt,
      'readingTimeSeconds': instance.readingTimeSeconds,
    };
