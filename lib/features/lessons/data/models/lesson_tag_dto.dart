import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_tag_dto.freezed.dart';
part 'lesson_tag_dto.g.dart';

@freezed
abstract class LessonTagDto with _$LessonTagDto {
  const factory LessonTagDto({
    required String lessonId,
    required String tag,
    @Default('manual') String source,
  }) = _LessonTagDto;

  factory LessonTagDto.fromJson(Map<String, dynamic> json) =>
      _$LessonTagDtoFromJson(json);
}
