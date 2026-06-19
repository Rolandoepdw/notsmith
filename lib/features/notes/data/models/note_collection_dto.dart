import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_collection_dto.freezed.dart';
part 'note_collection_dto.g.dart';

@freezed
abstract class NoteCollectionDto with _$NoteCollectionDto {
  const factory NoteCollectionDto({
    required String noteId,
    required String collectionId,
  }) = _NoteCollectionDto;

  factory NoteCollectionDto.fromJson(Map<String, dynamic> json) =>
      _$NoteCollectionDtoFromJson(json);
}
