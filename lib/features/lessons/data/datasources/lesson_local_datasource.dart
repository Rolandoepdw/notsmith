import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/lessons/data/models/lesson_dto.dart';

class LessonLocalDataSource {
  final DatabaseHelper _db;
  LessonLocalDataSource(this._db);

  Future<List<LessonDto>> getAll() async {
    final db = await _db.database;
    final maps = await db.query('lessons', orderBy: 'updated_at DESC');
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<LessonDto?> getById(String id) async {
    final db = await _db.database;
    final maps = await db.query('lessons', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return LessonDto.fromJson(maps.first);
  }

  Future<List<LessonDto>> getByCollection(String collectionId) async {
    final db = await _db.database;
    final maps = await db.rawQuery('''
      SELECT l.* FROM lessons l
      INNER JOIN lesson_collections lc ON l.id = lc.lesson_id
      WHERE lc.collection_id = ?
      ORDER BY l.updated_at DESC
    ''', [collectionId]);
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<List<LessonDto>> getFavorites() async {
    final db = await _db.database;
    final maps = await db.rawQuery('''
      SELECT l.* FROM lessons l
      INNER JOIN favorites f ON l.id = f.lesson_id
      ORDER BY f.created_at DESC
    ''');
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<List<LessonDto>> search(String query) async {
    final db = await _db.database;
    final maps = await db.query(
      'lessons',
      where: 'title LIKE ? OR content_md LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'updated_at DESC',
    );
    return maps.map((m) => LessonDto.fromJson(m)).toList();
  }

  Future<void> insert(LessonDto lesson) async {
    final db = await _db.database;
    await db.insert('lessons', lesson.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> update(LessonDto lesson) async {
    final db = await _db.database;
    await db.update('lessons', lesson.toJson(),
        where: 'id = ?', whereArgs: [lesson.id]);
  }

  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.delete('lessons', where: 'id = ?', whereArgs: [id]);
  }
}
