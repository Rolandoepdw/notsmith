import 'package:freezed_annotation/freezed_annotation.dart';

part 'asset_dto.freezed.dart';
part 'asset_dto.g.dart';

@freezed
abstract class AssetDto with _$AssetDto {
  const factory AssetDto({
    required String id,
    required String lessonId,
    required String type,
    required String src,
    String? alt,
    String? caption,
  }) = _AssetDto;

  factory AssetDto.fromJson(Map<String, dynamic> json) =>
      _$AssetDtoFromJson(json);
}
