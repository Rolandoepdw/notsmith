import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notsmith/features/notes/data/models/note_dto.dart';

void main() {
  group('NoteLocalDataSource', () {
    late DatabaseHelper dbHelper;
    late NoteLocalDataSource dataSource;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      // Isolate this test file from the others: a shared on-disk database
      // causes "database is locked" when the suite runs in parallel.
      await DatabaseHelper.instance.close();
      DatabaseHelper.overridePath = ':memory:';
    });

    setUp(() async {
      dbHelper = DatabaseHelper.instance;
      dataSource = NoteLocalDataSource(dbHelper);
      final db = await dbHelper.database;
      // Clean all tables before each test
      await db.delete('notes');
      await db.delete('questions');
      await db.delete('mermaidCharts');
      await db.delete('assets');
      await db.delete('progress');
      await db.delete('collections');
      await db.delete('noteCollections');
      await db.delete('favorites');
      await db.delete('noteTags');
      await db.delete('users');
      await db.delete('backups');
    });

    tearDown(() async {
      await dbHelper.close();
    });

    test('insert and getAll notes', () async {
      final dto = NoteDto(
        id: 'note-1',
        title: 'Test Note',
        contentMd: '# Hello',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);
      final all = await dataSource.getAll();

      expect(all.length, 1);
      expect(all.first.id, 'note-1');
      expect(all.first.title, 'Test Note');
      expect(all.first.contentMd, '# Hello');
    });

    test('getById returns note when exists', () async {
      final dto = NoteDto(
        id: 'note-2',
        title: 'Another Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);
      final result = await dataSource.getById('note-2');

      expect(result, isNotNull);
      expect(result!.id, 'note-2');
      expect(result.title, 'Another Note');
    });

    test('getById returns null when not exists', () async {
      final result = await dataSource.getById('non-existent');
      expect(result, isNull);
    });

    test('update note', () async {
      final dto = NoteDto(
        id: 'note-3',
        title: 'Original Title',
        contentMd: 'Original Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);

      final updatedDto = NoteDto(
        id: 'note-3',
        title: 'Updated Title',
        contentMd: 'Updated Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 2),
      );

      await dataSource.update(updatedDto);
      final result = await dataSource.getById('note-3');

      expect(result!.title, 'Updated Title');
      expect(result.contentMd, 'Updated Content');
    });

    test('delete note', () async {
      final dto = NoteDto(
        id: 'note-4',
        title: 'To Delete',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);
      await dataSource.delete('note-4');
      final result = await dataSource.getById('note-4');

      expect(result, isNull);
    });

    test('search finds notes by title', () async {
      final dto1 = NoteDto(
        id: 'note-5',
        title: 'Flutter Tutorial',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      final dto2 = NoteDto(
        id: 'note-6',
        title: 'Dart Guide',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto1);
      await dataSource.insert(dto2);

      final results = await dataSource.search('Flutter');
      expect(results.length, 1);
      expect(results.first.title, 'Flutter Tutorial');
    });

    test('search finds notes by content', () async {
      final dto = NoteDto(
        id: 'note-7',
        title: 'Note',
        contentMd: 'This has flutter in content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);

      final results = await dataSource.search('flutter');
      expect(results.length, 1);
      expect(results.first.id, 'note-7');
    });

    test('getFavorites returns only favorites', () async {
      final dto1 = NoteDto(
        id: 'note-8',
        title: 'Regular Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
      final dto2 = NoteDto(
        id: 'note-9',
        title: 'Favorite Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto1);
      await dataSource.insert(dto2);

      // Add to favorites
      final db = await dbHelper.database;
      await db.insert('favorites', {'noteId': 'note-9', 'createdAt': DateTime.now().millisecondsSinceEpoch});

      final favorites = await dataSource.getFavorites();
      expect(favorites.length, 1);
      expect(favorites.first.id, 'note-9');
    });

    test('getByCollection returns notes in collection', () async {
      final dto = NoteDto(
        id: 'note-10',
        title: 'Collection Note',
        contentMd: 'Content',
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await dataSource.insert(dto);

      // Create collection and add note
      final db = await dbHelper.database;
      await db.insert('collections', {
        'id': 'col-1',
        'name': 'Test Collection',
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
      await db.insert('noteCollections', {'noteId': 'note-10', 'collectionId': 'col-1'});

      final notes = await dataSource.getByCollection('col-1');
      expect(notes.length, 1);
      expect(notes.first.id, 'note-10');
    });
  });
}
