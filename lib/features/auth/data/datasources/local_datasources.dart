import 'package:sqflite/sqflite.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/auth/data/models/user_dto.dart';
import 'package:notsmith/features/auth/data/models/backup_dto.dart';

class UserLocalDataSource {
  final DatabaseHelper _db;
  UserLocalDataSource(this._db);

  Future<UserDto?> getById(String id) async {
    final db = await _db.database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return UserDto.fromJson(maps.first);
  }

  Future<void> insert(UserDto user) async {
    final db = await _db.database;
    await db.insert('users', user.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> updateLastLogin(String id) async {
    final db = await _db.database;
    await db.update('users', {
      'last_login_at': DateTime.now().millisecondsSinceEpoch,
    }, where: 'id = ?', whereArgs: [id]);
  }
}

class BackupLocalDataSource {
  final DatabaseHelper _db;
  BackupLocalDataSource(this._db);

  Future<List<BackupDto>> getByUserId(String userId) async {
    final db = await _db.database;
    final maps = await db.query('backups', where: 'user_id = ?', whereArgs: [userId], orderBy: 'created_at DESC');
    return maps.map((m) => BackupDto.fromJson(m)).toList();
  }

  Future<void> insert(BackupDto backup) async {
    final db = await _db.database;
    await db.insert('backups', backup.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.delete('backups', where: 'id = ?', whereArgs: [id]);
  }
}
