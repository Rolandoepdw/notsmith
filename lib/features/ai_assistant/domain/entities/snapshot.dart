import 'package:freezed_annotation/freezed_annotation.dart';

part 'snapshot.freezed.dart';

@freezed
abstract class EditorSnapshot with _$EditorSnapshot {
  const factory EditorSnapshot({
    required String id,
    required String contentMd,
    required DateTime timestamp,
    required String aiPrompt,
    required String changeDescription,
  }) = _EditorSnapshot;
}
