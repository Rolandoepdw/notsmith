import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/lessons/data/models/question_dto.dart';

class QuestionLocalDataSource {
  final DatabaseHelper _db;
  QuestionLocalDataSource(this._db);

  Future<List<QuestionDto>> getByLessonId(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('questions', where: 'lesson_id = ?', whereArgs: [lessonId]);
    return maps.map((m) => QuestionDto.fromJson(m)).toList();
  }

  Future<void> insert(QuestionDto question) async {
    final db = await _db.database;
    await db.insert('questions', question.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteByLessonId(String lessonId) async {
    final db = await _db.database;
    await db.delete('questions', where: 'lesson_id = ?', whereArgs: [lessonId]);
  }
}
