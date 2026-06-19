// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_tag_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteTagDto _$NoteTagDtoFromJson(Map<String, dynamic> json) => _NoteTagDto(
  noteId: json['noteId'] as String,
  tag: json['tag'] as String,
  source: json['source'] as String? ?? 'manual',
);

Map<String, dynamic> _$NoteTagDtoToJson(_NoteTagDto instance) =>
    <String, dynamic>{
      'noteId': instance.noteId,
      'tag': instance.tag,
      'source': instance.source,
    };
