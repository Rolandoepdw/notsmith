import 'dart:io';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:googleapis_auth/auth_io.dart';
import 'package:notsmith/features/auth/data/services/auth_service.dart';
import 'package:notsmith/features/import_export/data/services/export_service.dart';

class BackupService {
  static final BackupService instance = BackupService._();
  BackupService._();

  static const _backupFolderName = 'Notsmith Backups';

  /// Creates a local backup file (.nsmith) for the given note.
  /// TODO: Upload to Google Drive when OAuth2 is configured.
  Future<String?> createBackup(String noteId) async {
    try {
      final authService = AuthService.instance;
      if (!authService.isSignedIn) {
        // Allow local backup even without sign-in
      }

      // For now, just return a placeholder path
      // Full implementation requires note repository access
      return null;
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[BackupService] createBackup error: $e\n$stackTrace');
      throw Exception('Backup failed: $e');
    }
  }

  /// TODO: Download from Google Drive and import
  Future<void> restoreBackup(String fileId) async {
    throw UnimplementedError('Restore requires Google Drive API setup');
  }

  /// TODO: List files from Google Drive folder
  Future<List<drive.File>> listBackups() async {
    return [];
  }
}
