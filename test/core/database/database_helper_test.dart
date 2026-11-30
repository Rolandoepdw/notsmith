import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:notsmith/core/database/database_helper.dart';

void main() {
  group('DatabaseHelper', () {
    late DatabaseHelper dbHelper;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      await DatabaseHelper.instance.close();
      DatabaseHelper.overridePath = ':memory:';
    });

    setUp(() async {
      dbHelper = DatabaseHelper.instance;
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

    test('creates all tables successfully', () async {
      final db = await dbHelper.database;

      final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' AND name NOT LIKE 'android_%'",
      );

      final tableNames = tables.map((t) => t['name'] as String).toSet();
      expect(tableNames, containsAll([
        'notes',
        'questions',
        'mermaidCharts',
        'assets',
        'progress',
        'collections',
        'noteCollections',
        'favorites',
        'noteTags',
        'users',
        'backups',
      ]));
    });

    test('creates indexes successfully', () async {
      final db = await dbHelper.database;

      final indexes = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='index' AND name LIKE 'idx_%'",
      );

      final indexNames = indexes.map((t) => t['name'] as String).toSet();
      expect(indexNames, containsAll([
        'idx_questions_note',
        'idx_assets_note',
        'idx_mermaid_note',
        'idx_noteCollections_collection',
        'idx_noteTags_tag',
      ]));
    });

    test('database is singleton', () async {
      final db1 = await dbHelper.database;
      final db2 = await dbHelper.database;

      expect(identical(db1, db2), true);
    });

    test('insert and retrieve a note', () async {
      final db = await dbHelper.database;

      await db.insert('notes', {
        'id': 'test-1',
        'title': 'Test Note',
        'contentMd': '# Hello World',
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });

      final result = await db.query('notes', where: 'id = ?', whereArgs: ['test-1']);
      expect(result.length, 1);
      expect(result.first['title'], 'Test Note');
      expect(result.first['contentMd'], '# Hello World');
    });

    test('query non-existent returns empty', () async {
      final db = await dbHelper.database;
      final result = await db.query('notes', where: 'id = ?', whereArgs: ['non-existent']);
      expect(result, isEmpty);
    });
  });
}
