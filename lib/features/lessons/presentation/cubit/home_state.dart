import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(HomeStatus.initial) HomeStatus status,
    @Default([]) List<LessonItem> lessons,
    @Default([]) List<LessonItem> favorites,
    @Default([]) List<CollectionItem> collections,
    String? error,
  }) = _HomeState;
}

enum HomeStatus { initial, loading, success, error }

@freezed
abstract class LessonItem with _$LessonItem {
  const factory LessonItem({
    required String id,
    required String title,
    @Default(0) int progress,
    @Default(false) bool isCompleted,
    @Default(false) bool isFavorite,
    @Default([]) List<String> tags,
  }) = _LessonItem;
}

@freezed
abstract class CollectionItem with _$CollectionItem {
  const factory CollectionItem({
    required String id,
    required String name,
    String? icon,
    String? color,
    @Default(0) int lessonCount,
  }) = _CollectionItem;
}
