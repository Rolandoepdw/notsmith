---
title: Arquitectura
description: Clean Architecture, capas, DI y decisiones técnicas
---

# 02 — Arquitectura

## Filosofía

Clean Architecture por features. Cada feature es independiente con sus 3 capas. Las dependencias apuntan hacia adentro (dominio ← data ← presentation).

## Capas

```
┌─────────────────────────────────────────────┐
│              Presentation                    │
│  Cubits · Pages · Widgets · Animations       │
├─────────────────────────────────────────────┤
│                Domain                        │
│  Entities · Repos (abstract) · Use Cases     │
├─────────────────────────────────────────────┤
│                 Data                         │
│  Models (DTO) · Repos (impl) · Datasources   │
└─────────────────────────────────────────────┘
```

### Domain (nunca depende de nada)

```dart
// Entity — pura, sin dependencias externas
@freezed
class note with _$note {
  const factory note({
    required String id,
    required String title,
    required String contentMd,
    required List<Question> questions,
    required Map<String, String> mermaidCharts,
    required Map<String, AssetRef> assets,
  }) = _note;
}

// Repository — abstracto
abstract class noteRepository {
  Future<List<note>> getAll();
  Future<note?> getById(String id);
  Future<void> save(note note);
  Future<void> delete(String id);
}

// Use Case — una responsabilidad
class GetnotesUseCase {
  final noteRepository _repo;
  GetnotesUseCase(this._repo);
  Future<List<note>> call() => _repo.getAll();
}
```

### Data (implementa domain, conoce fuentes)

```dart
// DTO — serializable, mapea a DB
@freezed
class noteDto with _$noteDto {
  const factory noteDto({...}) = _noteDto;
  factory noteDto.fromJson(Map<String, dynamic> json) => _$noteDtoFromJson(json);
  factory noteDto.fromEntity(note entity) => ...;
  note toEntity() => ...;
}

// Datasource — SQLite
class noteLocalDatasource {
  final Database _db;
  // CRUD con sqflite
}

// Repository impl
class noteRepositoryImpl implements noteRepository {
  final noteLocalDatasource _local;
  // Implementación concreta
}
```

### Presentation (cubits + UI)

```dart
// Cubit
class notesCubit extends Cubit<notesState> {
  final GetnotesUseCase _getnotes;
  final DeletenoteUseCase _deletenote;

  Future<void> loadnotes() async {
    emit(state.copyWith(status: Status.loading));
    final notes = await _getnotes();
    emit(state.copyWith(status: Status.success, notes: notes));
  }
}

// State
@freezed
class notesState with _$notesState {
  const factory notesState({
    @Default(Status.initial) Status status,
    @Default([]) List<note> notes,
    String? error,
  }) = _notesState;
}
```

## Inyección de Dependencias

`get_it` + `injectable` con código generado:

```dart
// core/di/injection.dart
final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await getIt.init();
}

// Cada feature registra sus dependencias
@module
class notesModule {
  @singleton
  noteLocalDatasource datasource() => noteLocalDatasource();

  @singleton
  noteRepository repo(noteLocalDatasource ds) =>
    noteRepositoryImpl(ds);
}
```

## Base de Datos

### SQLite (sqflite) — datos relacionales

```sql
CREATE TABLE notes (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  content_md TEXT NOT NULL,
  cover_image_src TEXT,          -- ruta relativa al asset, NULL = sin cover
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);

CREATE TABLE questions (
  id TEXT PRIMARY KEY,
  note_id TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
  type TEXT NOT NULL, -- 'multiple_choice' | 'true_false'
  prompt TEXT NOT NULL,
  options TEXT, -- JSON array
  correct_answer TEXT NOT NULL,
  explanation_correct TEXT,
  explanation_incorrect TEXT
);

CREATE TABLE mermaid_charts (
  id TEXT PRIMARY KEY,
  note_id TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
  definition TEXT NOT NULL
);

CREATE TABLE assets (
  id TEXT PRIMARY KEY,
  note_id TEXT NOT NULL REFERENCES notes(id) ON DELETE CASCADE,
  type TEXT NOT NULL, -- 'image' | 'audio'
  src TEXT NOT NULL,
  alt TEXT,
  caption TEXT
);

CREATE TABLE progress (
  note_id TEXT PRIMARY KEY REFERENCES notes(id) ON DELETE CASCADE,
  questions_answered INTEGER DEFAULT 0,
  total_questions INTEGER DEFAULT 0,
  completed INTEGER DEFAULT 0,
  last_opened_at INTEGER,
  reading_time_seconds INTEGER DEFAULT 0
);

CREATE TABLE collections (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  icon TEXT,
  color TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at INTEGER NOT NULL
);

CREATE TABLE note_collections (
  note_id TEXT REFERENCES notes(id) ON DELETE CASCADE,
  collection_id TEXT REFERENCES collections(id) ON DELETE CASCADE,
  PRIMARY KEY (note_id, collection_id)
);

CREATE TABLE favorites (
  note_id TEXT PRIMARY KEY REFERENCES notes(id) ON DELETE CASCADE,
  created_at INTEGER NOT NULL
);

CREATE TABLE note_tags (
  note_id TEXT REFERENCES notes(id) ON DELETE CASCADE,
  tag TEXT NOT NULL,
  source TEXT DEFAULT 'manual',  -- 'manual' | 'auto'
  PRIMARY KEY (note_id, tag)
);

CREATE TABLE users (
  id TEXT PRIMARY KEY,                -- Google account UID
  email TEXT NOT NULL UNIQUE,
  display_name TEXT,
  photo_url TEXT,                     -- URL de la foto de perfil de Google
  created_at INTEGER NOT NULL,
  last_login_at INTEGER
);

CREATE TABLE backups (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  file_id TEXT NOT NULL,              -- Google Drive file ID
  file_name TEXT NOT NULL,
  file_size INTEGER,
  created_at INTEGER NOT NULL,
  status TEXT DEFAULT 'completed'     -- 'pending' | 'completed' | 'failed'
);
```

### shared_preferences — preferencias

```dart
// Preferencias simples: theme_mode, last_note_id, api_key, editor_font_size, etc.
class PreferencesService {
  final SharedPreferences _prefs;
  PreferencesService(this._prefs);

  String? get lastnoteId => _prefs.getString('last_note_id');
  set lastnoteId(String? v) => v != null ? _prefs.setString('last_note_id', v) : _prefs.remove('last_note_id');

  String? get aiApiKey => _prefs.getString('ai_api_key');
  set aiApiKey(String? v) => v != null ? _prefs.setString('ai_api_key', v) : _prefs.remove('ai_api_key');

  String get themeMode => _prefs.getString('theme_mode') ?? 'dark';
  set themeMode(String v) => _prefs.setString('theme_mode', v);

  double get editorFontSize => _prefs.getDouble('editor_font_size') ?? 16.0;
  set editorFontSize(double v) => _prefs.setDouble('editor_font_size', v);
}
```

## Navegación

GoRouter con declaración por feature:

```dart
final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomePage()),
    GoRoute(path: '/note/:id', builder: (_, state) => noteReaderPage(id: state.pathParameters['id']!)),
    GoRoute(path: '/editor', builder: (_, __) => const EditorPage()),
    GoRoute(path: '/editor/:id', builder: (_, state) => EditorPage(noteId: state.pathParameters['id'])),
  ],
);
```

## Modelo de Dominio — note

```dart
@freezed
class note with _$note {
  const factory note({
    required String id,
    required String title,
    required String contentMd,
    String? coverImageSrc,
    required List<Question> questions,
    required Map<String, String> mermaidCharts,
    required Map<String, AssetRef> assets,
    required List<String> tags,
    required List<String> collectionIds,
    required bool isFavorite,
    Progress? progress,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _note;
}
```

## Modelo de Dominio — Question (sealed)

```dart
@freezed
class Question with _$Question {
  const factory Question.multipleChoice({
    required String id,
    required String prompt,
    required List<String> options,
    required int correctOptionIndex,
    String? explanationCorrect,
    String? explanationIncorrect,
  }) = MultipleChoiceQuestion;

  const factory Question.trueFalse({
    required String id,
    required String prompt,
    required bool correctAnswer,
    String? explanationCorrect,
    String? explanationIncorrect,
  }) = TrueFalseQuestion;
}
```

## Modelo de Dominio — Collection

```dart
@freezed
class Collection with _$Collection {
  const factory Collection({
    required String id,
    required String name,
    String? icon,
    String? color,
    @Default(0) int sortOrder,
    required DateTime createdAt,
  }) = _Collection;
}
```

## Modelo de Dominio — Progress

```dart
@freezed
class Progress with _$Progress {
  const factory Progress({
    required String noteId,
    @Default(0) int questionsAnswered,
    @Default(0) int totalQuestions,
    @Default(false) bool completed,
    DateTime? lastOpenedAt,
    @Default(0) int readingTimeSeconds,
  }) = _Progress;
}
```

## Modelo de Dominio — User

```dart
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    String? displayName,
    String? photoUrl,
    required DateTime createdAt,
    DateTime? lastLoginAt,
  }) = _User;
}
```

## Modelo de Dominio — Backup

```dart
@freezed
class Backup with _$Backup {
  const factory Backup({
    required String id,
    required String userId,
    required String fileId,
    required String fileName,
    int? fileSize,
    required DateTime createdAt,
    @Default('completed') String status,
  }) = _Backup;
}
```
