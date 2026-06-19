import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/note.dart';

part 'note_dto.freezed.dart';
part 'note_dto.g.dart';

@freezed
abstract class NoteDto with _$NoteDto {
  const factory NoteDto({
    required String id,
    required String title,
    required String contentMd,
    String? coverImageSrc,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NoteDto;

  factory NoteDto.fromJson(Map<String, dynamic> json) => NoteDto(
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

  factory NoteDto.fromEntity(Note entity) => NoteDto(
        id: entity.id,
        title: entity.title,
        contentMd: entity.contentMd,
        coverImageSrc: entity.coverImageSrc,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );
}

extension NoteDtoX on NoteDto {
  Note toEntity() => Note(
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
