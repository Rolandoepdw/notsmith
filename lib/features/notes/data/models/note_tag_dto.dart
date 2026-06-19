import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_tag_dto.freezed.dart';
part 'note_tag_dto.g.dart';

@freezed
abstract class NoteTagDto with _$NoteTagDto {
  const factory NoteTagDto({
    required String noteId,
    required String tag,
    @Default('manual') String source,
  }) = _NoteTagDto;

  factory NoteTagDto.fromJson(Map<String, dynamic> json) =>
      _$NoteTagDtoFromJson(json);
}
