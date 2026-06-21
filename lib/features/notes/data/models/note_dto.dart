import 'dart:convert';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/note.dart';
import '../../domain/entities/content_segment.dart';

part 'note_dto.freezed.dart';
part 'note_dto.g.dart';

@freezed
abstract class NoteDto with _$NoteDto {
  const factory NoteDto({
    required String id,
    required String title,
    required String contentMd,
    String? coverImageSrc,
    String? assetsJson,
    String? questionsJson,
    String? mermaidChartsJson,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NoteDto;

  factory NoteDto.fromJson(Map<String, dynamic> json) => NoteDto(
        id: json['id'] as String,
        title: json['title'] as String,
        contentMd: (json['contentMd'] ?? json['content_md'] ?? '') as String,
        coverImageSrc: (json['coverImageSrc'] ?? json['cover_image_src']) as String?,
        assetsJson: json['assetsJson'] as String?,
        questionsJson: json['questionsJson'] as String?,
        mermaidChartsJson: json['mermaidChartsJson'] as String?,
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
        assetsJson: entity.assets.isNotEmpty ? jsonEncode(Map.fromEntries(entity.assets.entries.map((e) => MapEntry(e.key, {'type': e.value.type, 'src': e.value.src})))) : null,
        questionsJson: entity.questions.isNotEmpty ? '[]' : null,
        mermaidChartsJson: entity.mermaidCharts.isNotEmpty ? jsonEncode(entity.mermaidCharts) : null,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );
}

extension NoteDtoX on NoteDto {
  Note toEntity() {
    final assets = <String, AssetRef>{};
    if (assetsJson != null && assetsJson!.isNotEmpty) {
      try {
        final map = jsonDecode(assetsJson!) as Map<String, dynamic>;
        for (final entry in map.entries) {
          final val = entry.value as Map<String, dynamic>;
          assets[entry.key] = AssetRef(type: val['type'] as String? ?? 'image', src: val['src'] as String? ?? '');
        }
      } catch (_) {}
    }
    final mermaidCharts = <String, String>{};
    if (mermaidChartsJson != null && mermaidChartsJson!.isNotEmpty) {
      try {
        mermaidCharts.addAll(Map<String, String>.from(jsonDecode(mermaidChartsJson!) as Map));
      } catch (_) {}
    }
    return Note(
      id: id,
      title: title,
      contentMd: contentMd,
      coverImageSrc: coverImageSrc,
      questions: const [],
      mermaidCharts: mermaidCharts,
      assets: assets,
      tags: const [],
      collectionIds: const [],
      isFavorite: false,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
