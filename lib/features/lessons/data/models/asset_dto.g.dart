// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssetDto _$AssetDtoFromJson(Map<String, dynamic> json) => _AssetDto(
  id: json['id'] as String,
  lessonId: json['lessonId'] as String,
  type: json['type'] as String,
  src: json['src'] as String,
  alt: json['alt'] as String?,
  caption: json['caption'] as String?,
);

Map<String, dynamic> _$AssetDtoToJson(_AssetDto instance) => <String, dynamic>{
  'id': instance.id,
  'lessonId': instance.lessonId,
  'type': instance.type,
  'src': instance.src,
  'alt': instance.alt,
  'caption': instance.caption,
};
