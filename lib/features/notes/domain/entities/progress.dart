import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress.freezed.dart';

@freezed
abstract class Progress with _$Progress {
  const factory Progress({
    required String noteId,
    @Default(0) int questionsAnswered,
    @Default(0) int totalQuestions,
    @Default(false) bool completed,
    DateTime? lastOpenedAt,
    @Default(0) int readingTimeSeconds,
    @Default(0) int readingPosition,
  }) = _Progress;
}
