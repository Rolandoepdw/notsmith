import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetLessonsUseCase _getLessons;
  final GetCollectionsUseCase _getCollections;

  HomeCubit({
    required GetLessonsUseCase getLessons,
    required GetCollectionsUseCase getCollections,
  })  : _getLessons = getLessons,
        _getCollections = getCollections,
        super(const HomeState());

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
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

      final favorites = lessonItems.where((l) => l.isFavorite).toList();

      emit(state.copyWith(
        status: HomeStatus.success,
        lessons: lessonItems,
        favorites: favorites,
        collections: collectionItems,
      ));
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[HomeCubit] Error: $e\n$stackTrace');
      emit(state.copyWith(status: HomeStatus.error, error: e.toString()));
    }
  }
}
