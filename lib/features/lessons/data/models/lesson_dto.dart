import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';

part 'lesson_dto.freezed.dart';
part 'lesson_dto.g.dart';

@freezed
abstract class LessonDto with _$LessonDto {
  const factory LessonDto({
    required String id,
    required String title,
    required String contentMd,
    String? coverImageSrc,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LessonDto;

  factory LessonDto.fromJson(Map<String, dynamic> json) =>
      _$LessonDtoFromJson(json);

  factory LessonDto.fromEntity(Lesson entity) => LessonDto(
        id: entity.id,
        title: entity.title,
        contentMd: entity.contentMd,
        coverImageSrc: entity.coverImageSrc,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );
}

extension LessonDtoX on LessonDto {
  Lesson toEntity() => Lesson(
        id: id,
        title: title,
        contentMd: contentMd,
        coverImageSrc: coverImageSrc,
        questions: const [],
        mermaidCharts: const {},
        assets: const {},
        tags: const [],
        collectionIds: const [],
        isFavorite: false,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
