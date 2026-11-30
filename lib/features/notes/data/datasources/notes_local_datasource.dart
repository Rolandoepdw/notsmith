import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/notes/data/models/mermaid_chart_dto.dart';
import 'package:notsmith/features/notes/data/models/asset_dto.dart';
import 'package:notsmith/features/notes/data/models/progress_dto.dart';
import 'package:notsmith/features/notes/data/models/collection_dto.dart';

class MermaidLocalDataSource {
  final DatabaseHelper _db;
  MermaidLocalDataSource(this._db);

  Future<List<MermaidChartDto>> getByNoteId(String noteId) async {
    final db = await _db.database;
    final maps = await db.query('mermaidCharts', where: 'noteId = ?', whereArgs: [noteId]);
    return maps.map((m) => MermaidChartDto.fromJson(m)).toList();
  }

  Future<void> insert(MermaidChartDto chart) async {
    final db = await _db.database;
    await db.insert('mermaidCharts', chart.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteByNoteId(String noteId) async {
    final db = await _db.database;
    await db.delete('mermaidCharts', where: 'noteId = ?', whereArgs: [noteId]);
  }
}

class AssetLocalDataSource {
  final DatabaseHelper _db;
  AssetLocalDataSource(this._db);

  Future<List<AssetDto>> getByNoteId(String noteId) async {
    final db = await _db.database;
    final maps = await db.query('assets', where: 'noteId = ?', whereArgs: [noteId]);
    return maps.map((m) => AssetDto.fromJson(m)).toList();
  }

  Future<void> insert(AssetDto asset) async {
    final db = await _db.database;
    await db.insert('assets', asset.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteByNoteId(String noteId) async {
    final db = await _db.database;
    await db.delete('assets', where: 'noteId = ?', whereArgs: [noteId]);
  }
}

class ProgressLocalDataSource {
  final DatabaseHelper _db;
  ProgressLocalDataSource(this._db);

  Future<ProgressDto?> getByNoteId(String noteId) async {
    final db = await _db.database;
    final maps = await db.query('progress', where: 'noteId = ?', whereArgs: [noteId]);
    if (maps.isEmpty) return null;
    return ProgressDto.fromJson(maps.first);
  }

  Future<void> insert(ProgressDto progress) async {
    final db = await _db.database;
    final map = progress.toJson();
    map['completed'] = progress.completed ? 1 : 0;
    await db.insert('progress', map, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> update(ProgressDto progress) async {
    final db = await _db.database;
    await db.update('progress', progress.toJson(), where: 'noteId = ?', whereArgs: [progress.noteId]);
  }
}

class CollectionLocalDataSource {
  final DatabaseHelper _db;
  CollectionLocalDataSource(this._db);

  Future<List<CollectionDto>> getAll() async {
    final db = await _db.database;
    final maps = await db.query('collections', orderBy: 'sortOrder ASC');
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
    return maps.map((m) => m['noteId'] as String).toList();
  }

  Future<void> add(String noteId) async {
    final db = await _db.database;
    await db.insert('favorites', {
      'noteId': noteId,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> remove(String noteId) async {
    final db = await _db.database;
    await db.delete('favorites', where: 'noteId = ?', whereArgs: [noteId]);
  }

  Future<bool> isFavorite(String noteId) async {
    final db = await _db.database;
    final maps = await db.query('favorites', where: 'noteId = ?', whereArgs: [noteId]);
    return maps.isNotEmpty;
  }
}

class TagLocalDataSource {
  final DatabaseHelper _db;
  TagLocalDataSource(this._db);

  Future<List<String>> getTagsByNoteId(String noteId) async {
    final db = await _db.database;
    final maps = await db.query('noteTags', where: 'noteId = ?', whereArgs: [noteId]);
    return maps.map((m) => m['tag'] as String).toList();
  }

  Future<List<String>> getAllTags() async {
    final db = await _db.database;
    final maps = await db.rawQuery('SELECT DISTINCT tag FROM noteTags ORDER BY tag');
    return maps.map((m) => m['tag'] as String).toList();
  }

  Future<void> addTag(String noteId, String tag, {String source = 'manual'}) async {
    final db = await _db.database;
    await db.insert('noteTags', {
      'noteId': noteId,
      'tag': tag,
      'source': source,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeTag(String noteId, String tag) async {
    final db = await _db.database;
    await db.delete('noteTags', where: 'noteId = ? AND tag = ?', whereArgs: [noteId, tag]);
  }

  Future<void> deleteByNoteId(String noteId) async {
    final db = await _db.database;
    await db.delete('noteTags', where: 'noteId = ?', whereArgs: [noteId]);
  }
}
