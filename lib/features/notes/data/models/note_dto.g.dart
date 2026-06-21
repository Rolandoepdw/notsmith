// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteDto _$NoteDtoFromJson(Map<String, dynamic> json) => _NoteDto(
  id: json['id'] as String,
  title: json['title'] as String,
  contentMd: json['contentMd'] as String,
  coverImageSrc: json['coverImageSrc'] as String?,
  assetsJson: json['assetsJson'] as String?,
  questionsJson: json['questionsJson'] as String?,
  mermaidChartsJson: json['mermaidChartsJson'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$NoteDtoToJson(_NoteDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'contentMd': instance.contentMd,
  'coverImageSrc': instance.coverImageSrc,
  'assetsJson': instance.assetsJson,
  'questionsJson': instance.questionsJson,
  'mermaidChartsJson': instance.mermaidChartsJson,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
