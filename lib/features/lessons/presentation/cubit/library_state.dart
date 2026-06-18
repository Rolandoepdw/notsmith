import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';

part 'library_state.freezed.dart';

@freezed
abstract class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(LibraryStatus.initial) LibraryStatus status,
    @Default([]) List<LessonItem> lessons,
    @Default([]) List<CollectionItem> collections,
    String? error,
  }) = _LibraryState;
}

enum LibraryStatus { initial, loading, success, error }
