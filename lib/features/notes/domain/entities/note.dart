import 'package:freezed_annotation/freezed_annotation.dart';
import 'question.dart';
import 'progress.dart';

part 'note.freezed.dart';

@freezed
abstract class Note with _$Note {
  const factory Note({
    required String id,
    required String title,
    required String contentMd,
    String? coverImageSrc,
    @Default([]) List<Question> questions,
    @Default({}) Map<String, String> mermaidCharts,
    @Default({}) Map<String, AssetRef> assets,
    @Default([]) List<String> tags,
    @Default([]) List<String> collectionIds,
    @Default(false) bool isFavorite,
    Progress? progress,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Note;
}

@freezed
abstract class AssetRef with _$AssetRef {
  const factory AssetRef({
    required String type, // 'image' | 'audio'
    required String src,
    String? alt,
    String? caption,
  }) = _AssetRef;
}
