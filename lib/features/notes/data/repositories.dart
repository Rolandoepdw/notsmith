import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/notes/data/models/asset_dto.dart';
import 'package:notsmith/features/notes/data/models/collection_dto.dart';
import 'package:notsmith/features/notes/data/models/mermaid_chart_dto.dart';
import 'package:notsmith/features/notes/data/models/note_dto.dart';
import 'package:notsmith/features/notes/data/models/progress_dto.dart';
import 'package:notsmith/features/notes/data/models/question_dto.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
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
  }) : _noteDs = noteDs,
       _questionDs = questionDs,
       _mermaidDs = mermaidDs,
       _assetDs = assetDs,
       _progressDs = progressDs,
       _favoriteDs = favoriteDs,
       _tagDs = tagDs;

  @override
  Future<List<Note>> getAll() async {
    final dtos = await _noteDs.getAll();
    final favoriteIds = (await _favoriteDs.getFavoriteIds()).toSet();
    final notes = <Note>[];
    for (final dto in dtos) {
      notes.add(await _hydrate(dto.toEntity(), favoriteIds: favoriteIds));
    }
    return notes;
  }

  /// Loads the relations that are stored in their own tables (favorites,
  /// tags and progress) so the UI gets a complete note.
  Future<Note> _hydrate(Note note, {Set<String>? favoriteIds}) async {
    final isFavorite = favoriteIds != null
        ? favoriteIds.contains(note.id)
        : await _favoriteDs.isFavorite(note.id);
    final tags = await _tagDs.getTagsByNoteId(note.id);
    final progressDto = await _progressDs.getByNoteId(note.id);
    return note.copyWith(
      isFavorite: isFavorite,
      tags: tags,
      progress: progressDto?.toEntity(),
    );
  }

  @override
  Future<Note?> getById(String id) async {
    final dto = await _noteDs.getById(id);
    if (dto == null) return null;
    var note = dto.toEntity();
    // Load assets from assets table
    final assetDtos = await _assetDs.getByNoteId(id);
    print('[Repo] getById $id: loaded ${assetDtos.length} assets');
    if (assetDtos.isNotEmpty) {
      final assets = <String, AssetRef>{};
      for (final a in assetDtos) {
        assets[a.id] = AssetRef(
          type: a.type,
          src: a.src,
          alt: a.alt,
          caption: a.caption,
        );
      }
      note = note.copyWith(assets: assets);
    }
    // Load questions from questions table
    final questionDtos = await _questionDs.getByNoteId(id);
    if (questionDtos.isNotEmpty) {
      note = note.copyWith(
        questions: questionDtos.map((d) => d.toEntity()).toList(),
      );
    }
    // Load mermaid charts from mermaid_charts table
    final mermaidDtos = await _mermaidDs.getByNoteId(id);
    if (mermaidDtos.isNotEmpty) {
      final charts = <String, String>{};
      for (final m in mermaidDtos) {
        charts[m.id] = m.definition;
      }
      note = note.copyWith(mermaidCharts: charts);
    }
    return _hydrate(note);
  }

  @override
  Future<List<Note>> getByCollection(String collectionId) async {
    final dtos = await _noteDs.getByCollection(collectionId);
    final favoriteIds = (await _favoriteDs.getFavoriteIds()).toSet();
    final notes = <Note>[];
    for (final dto in dtos) {
      notes.add(await _hydrate(dto.toEntity(), favoriteIds: favoriteIds));
    }
    return notes;
  }

  @override
  Future<List<Note>> getFavorites() async {
    final dtos = await _noteDs.getFavorites();
    final notes = <Note>[];
    for (final dto in dtos) {
      notes.add(await _hydrate(dto.toEntity(), favoriteIds: {dto.id}));
    }
    return notes;
  }

  @override
  Future<List<Note>> search(String query) async {
    final dtos = await _noteDs.search(query);
    final favoriteIds = (await _favoriteDs.getFavoriteIds()).toSet();
    final notes = <Note>[];
    for (final dto in dtos) {
      notes.add(await _hydrate(dto.toEntity(), favoriteIds: favoriteIds));
    }
    return notes;
  }

  @override
  Future<void> save(Note note) async {
    print(
      '[Repo] save note ${note.id}, assets=${note.assets.length}, contentMd=${note.contentMd.substring(0, note.contentMd.length.clamp(0, 100))}',
    );
    final dto = NoteDto(
      id: note.id,
      title: note.title,
      contentMd: note.contentMd,
      coverImageSrc: note.coverImageSrc,
      createdAt: note.createdAt,
      updatedAt: DateTime.now(),
    );
    await _noteDs.insert(dto);
    // Save assets
    await _assetDs.deleteByNoteId(note.id);
    for (final entry in note.assets.entries) {
      final asset = entry.value;
      print(
        '[Repo] saving asset: id=${entry.key}, type=${asset.type}, src=${asset.src}',
      );
      await _assetDs.insert(
        AssetDto(
          id: entry.key,
          noteId: note.id,
          type: asset.type,
          src: asset.src,
          alt: asset.alt,
          caption: asset.caption,
        ),
      );
    }
    // Save questions
    await _questionDs.deleteByNoteId(note.id);
    final questionInserts = <Future<void>>[];
    for (final q in note.questions) {
      q.when(
        multipleChoice:
            (id, prompt, options, correctIdx, expCorrect, expIncorrect) {
              questionInserts.add(
                _questionDs.insert(
                  QuestionDto(
                    id: id,
                    noteId: note.id,
                    type: 'multipleChoice',
                    prompt: prompt,
                    options: options.join('|'),
                    correctAnswer: correctIdx.toString(),
                    explanationCorrect: expCorrect,
                    explanationIncorrect: expIncorrect,
                  ),
                ),
              );
            },
        trueFalse: (id, prompt, correctAnswer, expCorrect, expIncorrect) {
          questionInserts.add(
            _questionDs.insert(
              QuestionDto(
                id: id,
                noteId: note.id,
                type: 'trueFalse',
                prompt: prompt,
                correctAnswer: correctAnswer.toString(),
                explanationCorrect: expCorrect,
                explanationIncorrect: expIncorrect,
              ),
            ),
          );
        },
      );
    }
    await Future.wait(questionInserts);
    // Save mermaid charts
    await _mermaidDs.deleteByNoteId(note.id);
    for (final entry in note.mermaidCharts.entries) {
      await _mermaidDs.insert(
        MermaidChartDto(
          id: entry.key,
          noteId: note.id,
          definition: entry.value,
        ),
      );
    }
    // Save tags
    await _tagDs.deleteByNoteId(note.id);
    for (final tag in note.tags) {
      await _tagDs.addTag(note.id, tag);
    }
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
      readingPosition: progress.readingPosition,
    );
    await _ds.insert(dto);
  }
}
