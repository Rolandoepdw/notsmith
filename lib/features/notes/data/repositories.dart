import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/notes/data/models/collection_dto.dart';
import 'package:notsmith/features/notes/data/models/note_dto.dart';
import 'package:notsmith/features/notes/data/models/progress_dto.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource _noteDs;
  final QuestionLocalDataSource _questionDs;
  final MermaidLocalDataSource _mermaidDs;
  final AssetLocalDataSource _assetDs;
  final ProgressLocalDataSource _progressDs;
  final FavoriteLocalDataSource _favoriteDs;
  final TagLocalDataSource _tagDs;

  NoteRepositoryImpl({
    required NoteLocalDataSource noteDs,
    required QuestionLocalDataSource questionDs,
    required MermaidLocalDataSource mermaidDs,
    required AssetLocalDataSource assetDs,
    required ProgressLocalDataSource progressDs,
    required FavoriteLocalDataSource favoriteDs,
    required TagLocalDataSource tagDs,
  })  : _noteDs = noteDs,
        _questionDs = questionDs,
        _mermaidDs = mermaidDs,
        _assetDs = assetDs,
        _progressDs = progressDs,
        _favoriteDs = favoriteDs,
        _tagDs = tagDs;

  @override
  Future<List<Note>> getAll() async {
    final dtos = await _noteDs.getAll();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<Note?> getById(String id) async {
    final dto = await _noteDs.getById(id);
    if (dto == null) return null;
    return dto.toEntity();
  }

  @override
  Future<List<Note>> getByCollection(String collectionId) async {
    final dtos = await _noteDs.getByCollection(collectionId);
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<List<Note>> getFavorites() async {
    final dtos = await _noteDs.getFavorites();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<List<Note>> search(String query) async {
    final dtos = await _noteDs.search(query);
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<void> save(Note note) async {
    final dto = NoteDto(
      id: note.id,
      title: note.title,
      contentMd: note.contentMd,
      coverImageSrc: note.coverImageSrc,
      createdAt: note.createdAt,
      updatedAt: DateTime.now(),
    );
    await _noteDs.insert(dto);
  }

  @override
  Future<void> delete(String id) async {
    await _noteDs.delete(id);
  }
}

class CollectionRepositoryImpl implements CollectionRepository {
  final CollectionLocalDataSource _ds;

  CollectionRepositoryImpl(this._ds);

  @override
  Future<List<Collection>> getAll() async {
    final dtos = await _ds.getAll();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<void> create(Collection collection) async {
    final dto = CollectionDto(
      id: collection.id,
      name: collection.name,
      icon: collection.icon,
      color: collection.color,
      sortOrder: collection.sortOrder,
      createdAt: collection.createdAt.millisecondsSinceEpoch,
    );
    await _ds.insert(dto);
  }

  @override
  Future<void> delete(String id) => _ds.delete(id);
}

class ProgressRepositoryImpl implements ProgressRepository {
  final ProgressLocalDataSource _ds;

  ProgressRepositoryImpl(this._ds);

  @override
  Future<Progress?> getByNoteId(String noteId) async {
    final dto = await _ds.getByNoteId(noteId);
    return dto?.toEntity();
  }

  @override
  Future<void> save(Progress progress) async {
    final dto = ProgressDto(
      noteId: progress.noteId,
      questionsAnswered: progress.questionsAnswered,
      totalQuestions: progress.totalQuestions,
      completed: progress.completed,
      lastOpenedAt: progress.lastOpenedAt?.millisecondsSinceEpoch,
      readingTimeSeconds: progress.readingTimeSeconds,
    );
    await _ds.insert(dto);
  }
}
