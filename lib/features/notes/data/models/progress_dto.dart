import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';

part 'progress_dto.freezed.dart';
part 'progress_dto.g.dart';

@freezed
abstract class ProgressDto with _$ProgressDto {
  const factory ProgressDto({
    required String noteId,
    @Default(0) int questionsAnswered,
    @Default(0) int totalQuestions,
    @Default(false) bool completed,
    int? lastOpenedAt,
    @Default(0) int readingTimeSeconds,
    @Default(0) int readingPosition,
  }) = _ProgressDto;

  factory ProgressDto.fromJson(Map<String, dynamic> json) => ProgressDto(
    noteId: json['noteId'] as String,
    questionsAnswered: (json['questionsAnswered'] as num?)?.toInt() ?? 0,
    totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
    completed: json['completed'] is int
        ? (json['completed'] as int) == 1
        : (json['completed'] as bool? ?? false),
    lastOpenedAt: (json['lastOpenedAt'] as num?)?.toInt(),
    readingTimeSeconds: (json['readingTimeSeconds'] as num?)?.toInt() ?? 0,
    readingPosition: (json['readingPosition'] as num?)?.toInt() ?? 0,
  );

  @override
  Map<String, dynamic> toJson() => {
    'noteId': noteId,
    'questionsAnswered': questionsAnswered,
    'totalQuestions': totalQuestions,
    'completed': completed ? 1 : 0,
    'lastOpenedAt': lastOpenedAt,
    'readingTimeSeconds': readingTimeSeconds,
    'readingPosition': readingPosition,
  };
}

extension ProgressDtoX on ProgressDto {
  Progress toEntity() => Progress(
    noteId: noteId,
    questionsAnswered: questionsAnswered,
    totalQuestions: totalQuestions,
    completed: completed,
    lastOpenedAt: lastOpenedAt != null
        ? DateTime.fromMillisecondsSinceEpoch(lastOpenedAt!)
        : null,
    readingTimeSeconds: readingTimeSeconds,
    readingPosition: readingPosition,
  );
}
