import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';

abstract class NoteRepository {
  Future<List<Note>> getAll();
  Future<Note?> getById(String id);
  Future<List<Note>> getByCollection(String collectionId);
  Future<List<Note>> getFavorites();
  Future<List<Note>> search(String query);
  Future<void> save(Note note);
  Future<void> delete(String id);
}

abstract class CollectionRepository {
  Future<List<Collection>> getAll();
  Future<void> create(Collection collection);
  Future<void> delete(String id);
}

abstract class ProgressRepository {
  Future<Progress?> getByNoteId(String noteId);
  Future<void> save(Progress progress);
}
