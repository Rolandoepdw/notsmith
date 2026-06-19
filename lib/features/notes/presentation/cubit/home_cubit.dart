import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetNotesUseCase _getNotes;
  final GetCollectionsUseCase _getCollections;

  HomeCubit({
    required GetNotesUseCase getNotes,
    required GetCollectionsUseCase getCollections,
  })  : _getNotes = getNotes,
        _getCollections = getCollections,
        super(const HomeState());

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final notes = await _getNotes();
      final collections = await _getCollections();

      final noteItems = notes.map((l) => NoteItem(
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

      final favorites = noteItems.where((l) => l.isFavorite).toList();

      emit(state.copyWith(
        status: HomeStatus.success,
        notes: noteItems,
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
