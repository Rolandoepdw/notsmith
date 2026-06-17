import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';

part 'collection_dto.freezed.dart';
part 'collection_dto.g.dart';

@freezed
abstract class CollectionDto with _$CollectionDto {
  const factory CollectionDto({
    required String id,
    required String name,
    String? icon,
    String? color,
    @Default(0) int sortOrder,
    required int createdAt,
  }) = _CollectionDto;

  factory CollectionDto.fromJson(Map<String, dynamic> json) =>
      _$CollectionDtoFromJson(json);
}

extension CollectionDtoX on CollectionDto {
  Collection toEntity() => Collection(
        id: id,
        name: name,
        icon: icon,
        color: color,
        sortOrder: sortOrder,
        createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      );
}
