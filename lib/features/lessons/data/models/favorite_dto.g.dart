// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoriteDto _$FavoriteDtoFromJson(Map<String, dynamic> json) => _FavoriteDto(
  lessonId: json['lessonId'] as String,
  createdAt: (json['createdAt'] as num).toInt(),
);

Map<String, dynamic> _$FavoriteDtoToJson(_FavoriteDto instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'createdAt': instance.createdAt,
    };
