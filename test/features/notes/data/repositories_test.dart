import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/notes/data/repositories.dart';
import 'package:notsmith/features/notes/data/models/note_dto.dart';
import 'package:notsmith/features/notes/data/models/progress_dto.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';

void main() {
  group('NoteRepositoryImpl', () {
    late DatabaseHelper dbHelper;
    late NoteRepositoryImpl repo;
    late FavoriteLocalDataSource favoriteDs;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      // Each test file gets its own in-memory database, avoiding locks
      // when the suite runs in parallel.
      await DatabaseHelper.instance.close();
      DatabaseHelper.overridePath = ':memory:';
    });

    setUp(() async {
      dbHelper = DatabaseHelper.instance;
      final noteDs = NoteLocalDataSource(dbHelper);
      favoriteDs = FavoriteLocalDataSource(dbHelper);
      final progressDs = ProgressLocalDataSource(dbHelper);
      repo = NoteRepositoryImpl(
        noteDs: noteDs,
        questionDs: QuestionLocalDataSource(dbHelper),
        mermaidDs: MermaidLocalDataSource(dbHelper),
        assetDs: AssetLocalDataSource(dbHelper),
        progressDs: progressDs,
        favoriteDs: favoriteDs,
        tagDs: TagLocalDataSource(dbHelper),
      );
      final db = await dbHelper.database;
      await db.delete('notes');
      await db.delete('collections');
      await db.delete('noteCollections');
      await db.delete('favorites');
      await db.delete('progress');
      await db.delete('noteTags');
    });

    tearDown(() async {
      await dbHelper.close();
    });

    test('getAll returns empty when no notes', () async {
      final result = await repo.getAll();
      expect(result, isEmpty);
    });

    test('getAll returns notes', () async {
      final note = Note(
        id: '1',
        title: 'Test Note',
        contentMd: '# Hello',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);

      final result = await repo.getAll();
      expect(result.length, 1);
      expect(result.first.id, '1');
      expect(result.first.title, 'Test Note');
    });

    test('getAll returns favorites, tags and progress', () async {
      final note = Note(
        id: 'relations',
        title: 'With relations',
        contentMd: '',
        tags: const ['flutter', 'tests'],
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);
      await favoriteDs.add('relations');
      await ProgressLocalDataSource(dbHelper).insert(ProgressDto(
        noteId: 'relations',
        questionsAnswered: 2,
        totalQuestions: 4,
        completed: false,
      ));

      final result = await repo.getById('relations');

      expect(result, isNotNull);
      expect(result!.isFavorite, isTrue);
      expect(result.tags, containsAll(['flutter', 'tests']));
      expect(result.progress?.questionsAnswered, 2);
    });

    test('saving an existing note keeps its favorite', () async {
      final note = Note(
        id: 'kept',
        title: 'Original',
        contentMd: '',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);
      await favoriteDs.add('kept');

      await repo.save(note.copyWith(title: 'Renamed'));
      final result = await repo.getById('kept');

      expect(result!.isFavorite, isTrue);
      expect(result.title, 'Renamed');
    });

    test('delete cascades to favorites and tags', () async {
      final note = Note(
        id: 'cascade',
        title: 'To delete',
        contentMd: '',
        tags: const ['tag'],
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);
      await favoriteDs.add('cascade');

      await repo.delete('cascade');

      final db = await dbHelper.database;
      final favorites = await db.query('favorites', where: 'noteId = ?', whereArgs: ['cascade']);
      final tags = await db.query('noteTags', where: 'noteId = ?', whereArgs: ['cascade']);
      expect(favorites, isEmpty);
      expect(tags, isEmpty);
      expect(await repo.getById('cascade'), isNull);
    });

    test('getById returns null when not found', () async {
      final result = await repo.getById('non-existent');
      expect(result, isNull);
    });

    test('getById returns note when found', () async {
      final note = Note(
        id: '2',
        title: 'Another Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);

      final result = await repo.getById('2');
      expect(result, isNotNull);
      expect(result!.id, '2');
    });

    test('delete removes note', () async {
      final note = Note(
        id: '3',
        title: 'To Delete',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);
      await repo.delete('3');

      final result = await repo.getById('3');
      expect(result, isNull);
    });

    test('search returns matching notes', () async {
      final note1 = Note(
        id: '4',
        title: 'Flutter Tutorial',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      final note2 = Note(
        id: '5',
        title: 'Dart Guide',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note1);
      await repo.save(note2);

      final results = await repo.search('Flutter');
      expect(results.length, 1);
      expect(results.first.title, 'Flutter Tutorial');
    });

    test('getFavorites returns only favorites', () async {
      final note1 = Note(
        id: '6',
        title: 'Regular',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      final note2 = Note(
        id: '7',
        title: 'Favorite',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note1);
      await repo.save(note2);

      final db = await dbHelper.database;
      await db.insert('favorites', {'noteId': '7', 'createdAt': DateTime.now().millisecondsSinceEpoch});

      final results = await repo.getFavorites();
      expect(results.length, 1);
      expect(results.first.id, '7');
    });

    test('getByCollection returns notes in collection', () async {
      final note = Note(
        id: '8',
        title: 'Collection Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      await repo.save(note);

      final db = await dbHelper.database;
      await db.insert('collections', {
        'id': 'col-1',
        'name': 'Test',
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
      await db.insert('noteCollections', {'noteId': '8', 'collectionId': 'col-1'});

      final results = await repo.getByCollection('col-1');
      expect(results.length, 1);
      expect(results.first.id, '8');
    });
  });

  group('CollectionRepositoryImpl', () {
    late DatabaseHelper dbHelper;
    late CollectionRepositoryImpl repo;

    setUp(() async {
      dbHelper = DatabaseHelper.instance;
      final ds = CollectionLocalDataSource(dbHelper);
      repo = CollectionRepositoryImpl(ds);
      final db = await dbHelper.database;
      await db.delete('collections');
      await db.delete('noteCollections');
    });

    tearDown(() async {
      await dbHelper.close();
    });

    test('getAll returns empty when no collections', () async {
      final result = await repo.getAll();
      expect(result, isEmpty);
    });

    test('create and getAll returns collections', () async {
      final collection = Collection(
        id: 'col-1',
        name: 'Test Collection',
        createdAt: DateTime(2024, 1, 1),
      );

      await repo.create(collection);
      final result = await repo.getAll();

      expect(result.length, 1);
      expect(result.first.name, 'Test Collection');
    });

    test('delete removes collection', () async {
      final collection = Collection(
        id: 'col-2',
        name: 'To Delete',
        createdAt: DateTime(2024, 1, 1),
      );

      await repo.create(collection);
      await repo.delete('col-2');
      final result = await repo.getAll();

      expect(result, isEmpty);
    });
  });

  group('ProgressRepositoryImpl', () {
    late DatabaseHelper dbHelper;
    late ProgressRepositoryImpl repo;

    setUp(() async {
      dbHelper = DatabaseHelper.instance;
      final ds = ProgressLocalDataSource(dbHelper);
      repo = ProgressRepositoryImpl(ds);
      final db = await dbHelper.database;
      await db.delete('progress');
    });

    tearDown(() async {
      await dbHelper.close();
    });

    test('getByNoteId returns null when not found', () async {
      final result = await repo.getByNoteId('non-existent');
      expect(result, isNull);
    });

    test('save and getByNoteId returns progress', () async {
      // progress.noteId references notes(id) with ON DELETE CASCADE.
      final noteDs = NoteLocalDataSource(dbHelper);
      await noteDs.insert(NoteDto(
        id: 'note-1',
        title: 'Progress note',
        contentMd: '',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      ));
      final progress = Progress(
        noteId: 'note-1',
        questionsAnswered: 5,
        totalQuestions: 10,
        completed: false,
        lastOpenedAt: DateTime.now(),
        readingTimeSeconds: 300,
      );

      await repo.save(progress);
      final result = await repo.getByNoteId('note-1');

      expect(result, isNotNull);
      expect(result!.noteId, 'note-1');
      expect(result.questionsAnswered, 5);
    });
  });
}
