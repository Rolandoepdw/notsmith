import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/entities/progress.dart';

part 'progress_dto.freezed.dart';
part 'progress_dto.g.dart';

@freezed
abstract class ProgressDto with _$ProgressDto {
  const factory ProgressDto({
    required String lessonId,
    @Default(0) int questionsAnswered,
    @Default(0) int totalQuestions,
    @Default(false) bool completed,
    int? lastOpenedAt,
    @Default(0) int readingTimeSeconds,
  }) = _ProgressDto;

  factory ProgressDto.fromJson(Map<String, dynamic> json) =>
      _$ProgressDtoFromJson(json);
}

extension ProgressDtoX on ProgressDto {
  Progress toEntity() => Progress(
        lessonId: lessonId,
        questionsAnswered: questionsAnswered,
        totalQuestions: totalQuestions,
        completed: completed,
        lastOpenedAt: lastOpenedAt != null
            ? DateTime.fromMillisecondsSinceEpoch(lastOpenedAt!)
            : null,
        readingTimeSeconds: readingTimeSeconds,
      );
}
