// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollectionDto _$CollectionDtoFromJson(Map<String, dynamic> json) =>
    _CollectionDto(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String?,
      color: json['color'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      createdAt: (json['createdAt'] as num).toInt(),
    );

Map<String, dynamic> _$CollectionDtoToJson(_CollectionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'color': instance.color,
      'sortOrder': instance.sortOrder,
      'createdAt': instance.createdAt,
    };
