import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(HomeStatus.initial) HomeStatus status,
    @Default([]) List<NoteItem> notes,
    @Default([]) List<NoteItem> favorites,
    @Default([]) List<CollectionItem> collections,
    String? error,
  }) = _HomeState;
}

enum HomeStatus { initial, loading, success, error }

@freezed
abstract class NoteItem with _$NoteItem {
  const factory NoteItem({
    required String id,
    required String title,
    @Default(0) int progress,
    @Default(false) bool isCompleted,
    @Default(false) bool isFavorite,
    @Default([]) List<String> tags,
  }) = _NoteItem;
}

@freezed
abstract class CollectionItem with _$CollectionItem {
  const factory CollectionItem({
    required String id,
    required String name,
    String? icon,
    String? color,
    @Default(0) int noteCount,
  }) = _CollectionItem;
}
