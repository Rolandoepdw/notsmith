// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mermaid_chart_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MermaidChartDto _$MermaidChartDtoFromJson(Map<String, dynamic> json) =>
    _MermaidChartDto(
      id: json['id'] as String,
      lessonId: json['lessonId'] as String,
      definition: json['definition'] as String,
    );

Map<String, dynamic> _$MermaidChartDtoToJson(_MermaidChartDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lessonId': instance.lessonId,
      'definition': instance.definition,
    };
