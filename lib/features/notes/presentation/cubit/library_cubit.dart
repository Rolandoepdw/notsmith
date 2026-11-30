import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';

part 'library_cubit.freezed.dart';

@freezed
abstract class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(LibraryStatus.initial) LibraryStatus status,
    @Default([]) List<NoteItem> notes,
    @Default([]) List<CollectionItem> collections,
    String? error,
  }) = _LibraryState;
}

enum LibraryStatus { initial, loading, success, error }

class LibraryCubit extends Cubit<LibraryState> {
  final GetNotesUseCase _getNotes;
  final GetCollectionsUseCase _getCollections;
  final DeleteNoteUseCase _deleteNote;
  final ToggleFavoriteUseCase _toggleFavorite;

  LibraryCubit({
    required GetNotesUseCase getNotes,
    required GetCollectionsUseCase getCollections,
    required DeleteNoteUseCase deleteNote,
    required ToggleFavoriteUseCase toggleFavorite,
  })  : _getNotes = getNotes,
        _getCollections = getCollections,
        _deleteNote = deleteNote,
        _toggleFavorite = toggleFavorite,
        super(const LibraryState());

  Future<void> deleteNote(String id) async {
    final previousNotes = state.notes;
    // Remove it optimistically so the dismissed card leaves the tree at once.
    emit(state.copyWith(
      notes: state.notes.where((n) => n.id != id).toList(),
    ));
    try {
      await _deleteNote(id);
      await load(showLoading: false);
    } catch (e) {
      emit(state.copyWith(
        status: LibraryStatus.error,
        error: e.toString(),
        notes: previousNotes,
      ));
    }
  }

  Future<void> toggleFavorite(String id) async {
    final index = state.notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      // Flip the star immediately, then confirm against the database.
      final newValue = !state.notes[index].isFavorite;
      emit(state.copyWith(
        notes: state.notes
            .map((n) => n.id == id ? n.copyWith(isFavorite: newValue) : n)
            .toList(),
      ));
    }
    try {
      await _toggleFavorite(id);
      await load(showLoading: false);
    } catch (e) {
      emit(state.copyWith(status: LibraryStatus.error, error: e.toString()));
    }
  }

  Future<void> load({bool showLoading = true}) async {
    if (showLoading) {
      emit(state.copyWith(status: LibraryStatus.loading));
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

      emit(state.copyWith(
        status: LibraryStatus.success,
        notes: noteItems,
        collections: collectionItems,
      ));
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[LibraryCubit] Error: $e\n$stackTrace');
      emit(state.copyWith(status: LibraryStatus.error, error: e.toString()));
    }
  }

  int _progressPercent(int answered, int total, {required bool completed}) {
    if (total <= 0) return completed ? 100 : 0;
    return ((answered / total) * 100).round().clamp(0, 100).toInt();
  }
}
