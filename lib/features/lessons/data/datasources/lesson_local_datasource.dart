import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/lessons/data/models/lesson_dto.dart';

class LessonLocalDataSource {
  final DatabaseHelper _db;
  LessonLocalDataSource(this._db);

  Future<List<LessonDto>> getAll() async {
    final db = await _db.database;
    final maps = await db.query('notes', orderBy: 'updatedAt DESC');
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<LessonDto?> getById(String id) async {
    final db = await _db.database;
    final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return LessonDto.fromJson(maps.first);
  }

  Future<List<LessonDto>> getByCollection(String collectionId) async {
    final db = await _db.database;
    final maps = await db.rawQuery('''
      SELECT n.* FROM notes n
      INNER JOIN noteCollections nc ON n.id = nc.noteId
      WHERE nc.collectionId = ?
      ORDER BY n.updatedAt DESC
    ''', [collectionId]);
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<List<LessonDto>> getFavorites() async {
    final db = await _db.database;
    final maps = await db.rawQuery('''
      SELECT n.* FROM notes n
      INNER JOIN favorites f ON n.id = f.noteId
      ORDER BY f.createdAt DESC
    ''');
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<List<LessonDto>> search(String query) async {
    final db = await _db.database;
    final maps = await db.query(
      'notes',
      where: 'title LIKE ? OR contentMd LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'updatedAt DESC',
    );
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<void> insert(LessonDto lesson) async {
    final db = await _db.database;
    await db.insert('notes', {
      'id': lesson.id,
      'title': lesson.title,
      'contentMd': lesson.contentMd,
      'coverImageSrc': lesson.coverImageSrc,
      'createdAt': lesson.createdAt.millisecondsSinceEpoch,
      'updatedAt': lesson.updatedAt.millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> update(LessonDto lesson) async {
    final db = await _db.database;
    await db.update('notes', {
      'id': lesson.id,
      'title': lesson.title,
      'contentMd': lesson.contentMd,
      'coverImageSrc': lesson.coverImageSrc,
      'createdAt': lesson.createdAt.millisecondsSinceEpoch,
      'updatedAt': lesson.updatedAt.millisecondsSinceEpoch,
    }, where: 'id = ?', whereArgs: [lesson.id]);
  }

  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
