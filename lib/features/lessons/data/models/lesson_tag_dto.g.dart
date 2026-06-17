// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_tag_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonTagDto _$LessonTagDtoFromJson(Map<String, dynamic> json) =>
    _LessonTagDto(
      lessonId: json['lessonId'] as String,
      tag: json['tag'] as String,
      source: json['source'] as String? ?? 'manual',
    );

Map<String, dynamic> _$LessonTagDtoToJson(_LessonTagDto instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'tag': instance.tag,
      'source': instance.source,
    };
