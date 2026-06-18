import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/lesson.dart';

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

  factory LessonDto.fromJson(Map<String, dynamic> json) => LessonDto(
        id: json['id'] as String,
        title: json['title'] as String,
        contentMd: (json['contentMd'] ?? json['content_md'] ?? '') as String,
        coverImageSrc: (json['coverImageSrc'] ?? json['cover_image_src']) as String?,
        createdAt: json['createdAt'] is int
            ? DateTime.fromMillisecondsSinceEpoch(json['createdAt'] as int)
            : DateTime.parse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] is int
            ? DateTime.fromMillisecondsSinceEpoch(json['updatedAt'] as int)
            : DateTime.parse(json['updatedAt'] as String),
      );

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
