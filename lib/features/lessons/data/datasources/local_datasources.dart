import 'package:sqflite/sqflite.dart';
import '../../../../core/database/database_helper.dart';
import '../../data/models/mermaid_chart_dto.dart';
import '../../data/models/asset_dto.dart';
import '../../data/models/progress_dto.dart';
import '../../data/models/collection_dto.dart';
import '../../data/models/lesson_collection_dto.dart';
import '../../data/models/favorite_dto.dart';
import '../../data/models/lesson_tag_dto.dart';

class MermaidLocalDataSource {
  final DatabaseHelper _db;
  MermaidLocalDataSource(this._db);

  Future<List<MermaidChartDto>> getByLessonId(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('mermaid_charts', where: 'lesson_id = ?', whereArgs: [lessonId]);
    return maps.map((m) => MermaidChartDto.fromJson(m)).toList();
  }

  Future<void> insert(MermaidChartDto chart) async {
    final db = await _db.database;
    await db.insert('mermaid_charts', chart.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteByLessonId(String lessonId) async {
    final db = await _db.database;
    await db.delete('mermaid_charts', where: 'lesson_id = ?', whereArgs: [lessonId]);
  }
}

class AssetLocalDataSource {
  final DatabaseHelper _db;
  AssetLocalDataSource(this._db);

  Future<List<AssetDto>> getByLessonId(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('assets', where: 'lesson_id = ?', whereArgs: [lessonId]);
    return maps.map((m) => AssetDto.fromJson(m)).toList();
  }

  Future<void> insert(AssetDto asset) async {
    final db = await _db.database;
    await db.insert('assets', asset.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteByLessonId(String lessonId) async {
    final db = await _db.database;
    await db.delete('assets', where: 'lesson_id = ?', whereArgs: [lessonId]);
  }
}

class ProgressLocalDataSource {
  final DatabaseHelper _db;
  ProgressLocalDataSource(this._db);

  Future<ProgressDto?> getByLessonId(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('progress', where: 'lesson_id = ?', whereArgs: [lessonId]);
    if (maps.isEmpty) return null;
    return ProgressDto.fromJson(maps.first);
  }

  Future<void> insert(ProgressDto progress) async {
    final db = await _db.database;
    await db.insert('progress', progress.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> update(ProgressDto progress) async {
    final db = await _db.database;
    await db.update('progress', progress.toJson(), where: 'lesson_id = ?', whereArgs: [progress.lessonId]);
  }
}

class CollectionLocalDataSource {
  final DatabaseHelper _db;
  CollectionLocalDataSource(this._db);

  Future<List<CollectionDto>> getAll() async {
    final db = await _db.database;
    final maps = await db.query('collections', orderBy: 'sort_order ASC');
    return maps.map((m) => CollectionDto.fromJson(m)).toList();
  }

  Future<void> insert(CollectionDto collection) async {
    final db = await _db.database;
    await db.insert('collections', collection.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.delete('collections', where: 'id = ?', whereArgs: [id]);
  }
}

class FavoriteLocalDataSource {
  final DatabaseHelper _db;
  FavoriteLocalDataSource(this._db);

  Future<List<String>> getFavoriteIds() async {
    final db = await _db.database;
    final maps = await db.query('favorites');
    return maps.map((m) => m['lesson_id'] as String).toList();
  }

  Future<void> add(String lessonId) async {
    final db = await _db.database;
    await db.insert('favorites', {
      'lesson_id': lessonId,
      'created_at': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> remove(String lessonId) async {
    final db = await _db.database;
    await db.delete('favorites', where: 'lesson_id = ?', whereArgs: [lessonId]);
  }

  Future<bool> isFavorite(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('favorites', where: 'lesson_id = ?', whereArgs: [lessonId]);
    return maps.isNotEmpty;
  }
}

class TagLocalDataSource {
  final DatabaseHelper _db;
  TagLocalDataSource(this._db);

  Future<List<String>> getTagsByLessonId(String lessonId) async {
    final db = await _db.database;
    final maps = await db.query('lesson_tags', where: 'lesson_id = ?', whereArgs: [lessonId]);
    return maps.map((m) => m['tag'] as String).toList();
  }

  Future<List<String>> getAllTags() async {
    final db = await _db.database;
    final maps = await db.rawQuery('SELECT DISTINCT tag FROM lesson_tags ORDER BY tag');
    return maps.map((m) => m['tag'] as String).toList();
  }

  Future<void> addTag(String lessonId, String tag, {String source = 'manual'}) async {
    final db = await _db.database;
    await db.insert('lesson_tags', {
      'lesson_id': lessonId,
      'tag': tag,
      'source': source,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeTag(String lessonId, String tag) async {
    final db = await _db.database;
    await db.delete('lesson_tags', where: 'lesson_id = ? AND tag = ?', whereArgs: [lessonId, tag]);
  }

  Future<void> deleteByLessonId(String lessonId) async {
    final db = await _db.database;
    await db.delete('lesson_tags', where: 'lesson_id = ?', whereArgs: [lessonId]);
  }
}
