import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';

class GetNotesUseCase {
  final NoteRepository _repo;
  GetNotesUseCase(this._repo);
  Future<List<Note>> call() => _repo.getAll();
}

class GetNoteByIdUseCase {
  final NoteRepository _repo;
  GetNoteByIdUseCase(this._repo);
  Future<Note?> call(String id) => _repo.getById(id);
}

class SaveNoteUseCase {
  final NoteRepository _repo;
  SaveNoteUseCase(this._repo);
  Future<void> call(Note note) async {
    print('[SaveNoteUseCase] calling repo.save with ${note.assets.length} assets');
    await _repo.save(note);
  }
}

class DeleteNoteUseCase {
  final NoteRepository _repo;
  DeleteNoteUseCase(this._repo);
  Future<void> call(String id) => _repo.delete(id);
}

class GetCollectionsUseCase {
  final CollectionRepository _repo;
  GetCollectionsUseCase(this._repo);
  Future<List<Collection>> call() => _repo.getAll();
}

class SearchNotesUseCase {
  final NoteRepository _repo;
  SearchNotesUseCase(this._repo);
  Future<List<Note>> call(String query) => _repo.search(query);
}

class ToggleFavoriteUseCase {
  final FavoriteLocalDataSource _ds;
  ToggleFavoriteUseCase(this._ds);
  Future<void> call(String noteId) async {
    final isFav = await _ds.isFavorite(noteId);
    if (isFav) {
      await _ds.remove(noteId);
    } else {
      await _ds.add(noteId);
    }
  }
}
