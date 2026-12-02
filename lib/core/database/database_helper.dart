import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// SQLite database helper — singleton
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._();
  DatabaseHelper._();

  static Database? _database;

  /// Optional path override used by tests (e.g. in-memory database).
  static String? overridePath;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static const int _version = 2;
  static const String _dbName = 'notsmith.db';

  Future<Database> _initDB() async {
    final path = overridePath ?? join(await getDatabasesPath(), _dbName);

    return await openDatabase(
      path,
      version: _version,
      onConfigure: (db) async {
        // Required for the ON DELETE CASCADE rules to take effect.
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        contentMd TEXT NOT NULL,
        coverImageSrc TEXT,
        assetsJson TEXT,
        questionsJson TEXT,
        mermaidChartsJson TEXT,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE questions (
        id TEXT PRIMARY KEY,
        noteId TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
        type TEXT NOT NULL,
        prompt TEXT NOT NULL,
        options TEXT,
        correctAnswer TEXT NOT NULL,
        explanationCorrect TEXT,
        explanationIncorrect TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE mermaidCharts (
        id TEXT PRIMARY KEY,
        noteId TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
        definition TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE assets (
        id TEXT PRIMARY KEY,
        noteId TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
        type TEXT NOT NULL,
        src TEXT NOT NULL,
        alt TEXT,
        caption TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE progress (
        noteId TEXT PRIMARY KEY REFERENCES notes(id) ON DELETE CASCADE,
        questionsAnswered INTEGER DEFAULT 0,
        totalQuestions INTEGER DEFAULT 0,
        completed INTEGER DEFAULT 0,
        lastOpenedAt INTEGER,
        readingTimeSeconds INTEGER DEFAULT 0,
        readingPosition INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE collections (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        icon TEXT,
        color TEXT,
        sortOrder INTEGER DEFAULT 0,
        createdAt INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE noteCollections (
        noteId TEXT REFERENCES notes(id) ON DELETE CASCADE,
        collectionId TEXT REFERENCES collections(id) ON DELETE CASCADE,
        PRIMARY KEY (noteId, collectionId)
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        noteId TEXT PRIMARY KEY REFERENCES notes(id) ON DELETE CASCADE,
        createdAt INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE noteTags (
        noteId TEXT REFERENCES notes(id) ON DELETE CASCADE,
        tag TEXT NOT NULL,
        source TEXT DEFAULT 'manual',
        PRIMARY KEY (noteId, tag)
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL UNIQUE,
        displayName TEXT,
        photoUrl TEXT,
        createdAt INTEGER NOT NULL,
        lastLoginAt INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE backups (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        fileId TEXT NOT NULL,
        fileName TEXT NOT NULL,
        fileSize INTEGER,
        createdAt INTEGER NOT NULL,
        status TEXT DEFAULT 'completed'
      )
    ''');

    await db.execute('CREATE INDEX idx_questions_note ON questions(noteId)');
    await db.execute('CREATE INDEX idx_assets_note ON assets(noteId)');
    await db.execute('CREATE INDEX idx_mermaid_note ON mermaidCharts(noteId)');
    await db.execute(
      'CREATE INDEX idx_noteCollections_collection ON noteCollections(collectionId)',
    );
    await db.execute('CREATE INDEX idx_noteTags_tag ON noteTags(tag)');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE progress ADD COLUMN readingPosition INTEGER DEFAULT 0',
      );
    }
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
