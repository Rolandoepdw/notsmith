import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// SQLite database helper — singleton
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._();
  DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static const int _version = 1;
  static const String _dbName = 'notsmith.db';

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _version,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Lessons
    await db.execute('''
      CREATE TABLE lessons (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        content_md TEXT NOT NULL,
        cover_image_src TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');

    // Questions
    await db.execute('''
      CREATE TABLE questions (
        id TEXT PRIMARY KEY,
        lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
        type TEXT NOT NULL,
        prompt TEXT NOT NULL,
        options TEXT,
        correct_answer TEXT NOT NULL,
        explanation_correct TEXT,
        explanation_incorrect TEXT
      )
    ''');

    // Mermaid charts
    await db.execute('''
      CREATE TABLE mermaid_charts (
        id TEXT PRIMARY KEY,
        lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
        definition TEXT NOT NULL
      )
    ''');

    // Assets
    await db.execute('''
      CREATE TABLE assets (
        id TEXT PRIMARY KEY,
        lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
        type TEXT NOT NULL,
        src TEXT NOT NULL,
        alt TEXT,
        caption TEXT
      )
    ''');

    // Progress
    await db.execute('''
      CREATE TABLE progress (
        lesson_id TEXT PRIMARY KEY REFERENCES lessons(id) ON DELETE CASCADE,
        questions_answered INTEGER DEFAULT 0,
        total_questions INTEGER DEFAULT 0,
        completed INTEGER DEFAULT 0,
        last_opened_at INTEGER,
        reading_time_seconds INTEGER DEFAULT 0
      )
    ''');

    // Collections
    await db.execute('''
      CREATE TABLE collections (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        icon TEXT,
        color TEXT,
        sort_order INTEGER DEFAULT 0,
        created_at INTEGER NOT NULL
      )
    ''');

    // Lesson-Collection junction
    await db.execute('''
      CREATE TABLE lesson_collections (
        lesson_id TEXT REFERENCES lessons(id) ON DELETE CASCADE,
        collection_id TEXT REFERENCES collections(id) ON DELETE CASCADE,
        PRIMARY KEY (lesson_id, collection_id)
      )
    ''');

    // Favorites
    await db.execute('''
      CREATE TABLE favorites (
        lesson_id TEXT PRIMARY KEY REFERENCES lessons(id) ON DELETE CASCADE,
        created_at INTEGER NOT NULL
      )
    ''');

    // Lesson tags
    await db.execute('''
      CREATE TABLE lesson_tags (
        lesson_id TEXT REFERENCES lessons(id) ON DELETE CASCADE,
        tag TEXT NOT NULL,
        source TEXT DEFAULT 'manual',
        PRIMARY KEY (lesson_id, tag)
      )
    ''');

    // Users
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL UNIQUE,
        display_name TEXT,
        photo_url TEXT,
        created_at INTEGER NOT NULL,
        last_login_at INTEGER
      )
    ''');

    // Backups
    await db.execute('''
      CREATE TABLE backups (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        file_id TEXT NOT NULL,
        file_name TEXT NOT NULL,
        file_size INTEGER,
        created_at INTEGER NOT NULL,
        status TEXT DEFAULT 'completed'
      )
    ''');

    // Indexes for performance
    await db.execute('CREATE INDEX idx_questions_lesson ON questions(lesson_id)');
    await db.execute('CREATE INDEX idx_assets_lesson ON assets(lesson_id)');
    await db.execute('CREATE INDEX idx_mermaid_lesson ON mermaid_charts(lesson_id)');
    await db.execute('CREATE INDEX idx_lesson_collections_collection ON lesson_collections(collection_id)');
    await db.execute('CREATE INDEX idx_lesson_tags_tag ON lesson_tags(tag)');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    // Future migrations go here
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
