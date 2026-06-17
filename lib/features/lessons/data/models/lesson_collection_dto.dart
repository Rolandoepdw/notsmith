import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_collection_dto.freezed.dart';
part 'lesson_collection_dto.g.dart';

@freezed
abstract class LessonCollectionDto with _$LessonCollectionDto {
  const factory LessonCollectionDto({
    required String lessonId,
    required String collectionId,
  }) = _LessonCollectionDto;

  factory LessonCollectionDto.fromJson(Map<String, dynamic> json) =>
      _$LessonCollectionDtoFromJson(json);
}
