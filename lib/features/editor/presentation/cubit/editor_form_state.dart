import 'package:freezed_annotation/freezed_annotation.dart';

part 'editor_form_state.freezed.dart';

@freezed
abstract class EditorFormState with _$EditorFormState {
  const factory EditorFormState({
    @Default(EditorStatus.initial) EditorStatus status,
    String? lessonId,
    @Default('') String title,
    @Default('') String contentMd,
    String? coverImagePath,
    @Default([]) List<String> tags,
    @Default(false) bool isPreviewMode,
    @Default(false) bool isDirty,
    String? error,
  }) = _EditorFormState;
}

enum EditorStatus {
  initial,
  loading,
  editing,
  saving,
  saved,
  error,
}
