import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';

part 'library_cubit.freezed.dart';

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

class LibraryCubit extends Cubit<LibraryState> {
  final GetLessonsUseCase _getLessons;
  final GetCollectionsUseCase _getCollections;

  LibraryCubit({
    required GetLessonsUseCase getLessons,
    required GetCollectionsUseCase getCollections,
  })  : _getLessons = getLessons,
        _getCollections = getCollections,
        super(const LibraryState());

  Future<void> load() async {
    emit(state.copyWith(status: LibraryStatus.loading));
    try {
      final lessons = await _getLessons();
      final collections = await _getCollections();

      final lessonItems = lessons.map((l) => LessonItem(
        id: l.id,
        title: l.title,
        progress: l.progress?.questionsAnswered ?? 0,
        isCompleted: l.progress?.completed ?? false,
        isFavorite: l.isFavorite,
        tags: l.tags,
      )).toList();

      final collectionItems = collections.map((c) => CollectionItem(
        id: c.id,
        name: c.name,
        icon: c.icon,
        color: c.color,
      )).toList();

      emit(state.copyWith(
        status: LibraryStatus.success,
        lessons: lessonItems,
        collections: collectionItems,
      ));
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[LibraryCubit] Error: $e\n$stackTrace');
      emit(state.copyWith(status: LibraryStatus.error, error: e.toString()));
    }
  }
}
