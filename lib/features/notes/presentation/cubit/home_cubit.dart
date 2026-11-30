import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetNotesUseCase _getNotes;
  final GetCollectionsUseCase _getCollections;
  final DeleteNoteUseCase _deleteNote;
  final ToggleFavoriteUseCase _toggleFavorite;

  HomeCubit({
    required GetNotesUseCase getNotes,
    required GetCollectionsUseCase getCollections,
    required DeleteNoteUseCase deleteNote,
    required ToggleFavoriteUseCase toggleFavorite,
  })  : _getNotes = getNotes,
        _getCollections = getCollections,
        _deleteNote = deleteNote,
        _toggleFavorite = toggleFavorite,
        super(const HomeState());

  Future<void> deleteNote(String id) async {
    final previousNotes = state.notes;
    final previousFavorites = state.favorites;
    // Remove it optimistically so the dismissed card leaves the tree at once.
    emit(state.copyWith(
      notes: state.notes.where((n) => n.id != id).toList(),
      favorites: state.favorites.where((n) => n.id != id).toList(),
    ));
    try {
      await _deleteNote(id);
      await load(showLoading: false);
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        error: e.toString(),
        notes: previousNotes,
        favorites: previousFavorites,
      ));
    }
  }

  Future<void> toggleFavorite(String id) async {
    final index = state.notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      // Flip the star immediately, then confirm against the database.
      final newValue = !state.notes[index].isFavorite;
      final notes = state.notes
          .map((n) => n.id == id ? n.copyWith(isFavorite: newValue) : n)
          .toList();
      emit(state.copyWith(
        notes: notes,
        favorites: notes.where((n) => n.isFavorite).toList(),
      ));
    }
    try {
      await _toggleFavorite(id);
      await load(showLoading: false);
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.error, error: e.toString()));
    }
  }

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(status: HomeStatus.loading));
    }
    try {
      final notes = await _getNotes();
      final collections = await _getCollections();

      final noteItems = notes.map((l) => NoteItem(
            id: l.id,
            title: l.title,
            progress: _progressPercent(l.progress?.questionsAnswered ?? 0,
                l.progress?.totalQuestions ?? 0,
                completed: l.progress?.completed ?? false),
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

  int _progressPercent(int answered, int total, {required bool completed}) {
    if (total <= 0) return completed ? 100 : 0;
    return ((answered / total) * 100).round().clamp(0, 100).toInt();
  }
}
