import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/notes/data/models/note_dto.dart';

class NoteLocalDataSource {
    final DatabaseHelper _db;
    NoteLocalDataSource(this._db);

    Future<List<NoteDto>> getAll() async {
        final db = await _db.database;
        final maps = await db.query('notes', orderBy: 'updatedAt DESC');
        return maps.map((m) => NoteDto.fromJson(m)).toList();
    }

    Future<NoteDto?> getById(String id) async {
        final db = await _db.database;
        final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
        if (maps.isEmpty) return null;
        return NoteDto.fromJson(maps.first);
    }

    Future<List<NoteDto>> getByCollection(String collectionId) async {
        final db = await _db.database;
        final maps = await db.rawQuery('''
      SELECT n.* FROM notes n
      INNER JOIN noteCollections nc ON n.id = nc.noteId
      WHERE nc.collectionId = ?
      ORDER BY n.updatedAt DESC
    ''', [collectionId]);
        return maps.map((m) => NoteDto.fromJson(m)).toList();
    }

    Future<List<NoteDto>> getFavorites() async {
        final db = await _db.database;
        final maps = await db.rawQuery('''
      SELECT n.* FROM notes n
      INNER JOIN favorites f ON n.id = f.noteId
      ORDER BY f.createdAt DESC
    ''');
        return maps.map((m) => NoteDto.fromJson(m)).toList();
    }

    Future<List<NoteDto>> search(String query) async {
        final db = await _db.database;
        final maps = await db.query(
            'notes',
            where: 'title LIKE ? OR contentMd LIKE ?',
            whereArgs: ['%$query%', '%$query%'],
            orderBy: 'updatedAt DESC'
        );
        return maps.map((m) => NoteDto.fromJson(m)).toList();
    }

    Future<void> insert(NoteDto note) async {
        final db = await _db.database;
        await db.insert('notes', {
                'id': note.id,
                'title': note.title,
                'contentMd': note.contentMd,
                'coverImageSrc': note.coverImageSrc,
                'assetsJson': note.assetsJson,
                'questionsJson': note.questionsJson,
                'mermaidChartsJson': note.mermaidChartsJson,
                'createdAt': note.createdAt.millisecondsSinceEpoch,
                'updatedAt': note.updatedAt.millisecondsSinceEpoch
            }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    Future<void> update(NoteDto note) async {
        final db = await _db.database;
        await db.update('notes', {
                'id': note.id,
                'title': note.title,
                'contentMd': note.contentMd,
                'coverImageSrc': note.coverImageSrc,
                'assetsJson': note.assetsJson,
                'questionsJson': note.questionsJson,
                'mermaidChartsJson': note.mermaidChartsJson,
                'createdAt': note.createdAt.millisecondsSinceEpoch,
                'updatedAt': note.updatedAt.millisecondsSinceEpoch
            }, where: 'id = ?', whereArgs: [note.id]);
    }

    Future<void> delete(String id) async {
        final db = await _db.database;
        await db.delete('notes', where: 'id = ?', whereArgs: [id]);
    }
}
