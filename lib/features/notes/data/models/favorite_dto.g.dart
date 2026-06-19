// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoriteDto _$FavoriteDtoFromJson(Map<String, dynamic> json) => _FavoriteDto(
  noteId: json['noteId'] as String,
  createdAt: (json['createdAt'] as num).toInt(),
);

Map<String, dynamic> _$FavoriteDtoToJson(_FavoriteDto instance) =>
    <String, dynamic>{
      'noteId': instance.noteId,
      'createdAt': instance.createdAt,
    };
