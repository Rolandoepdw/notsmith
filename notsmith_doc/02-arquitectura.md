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
class Lesson with _$Lesson {
  const factory Lesson({
    required String id,
    required String title,
    required String contentMd,
    required List<Question> questions,
    required Map<String, String> mermaidCharts,
    required Map<String, AssetRef> assets,
  }) = _Lesson;
}

// Repository — abstracto
abstract class LessonRepository {
  Future<List<Lesson>> getAll();
  Future<Lesson?> getById(String id);
  Future<void> save(Lesson lesson);
  Future<void> delete(String id);
}

// Use Case — una responsabilidad
class GetLessonsUseCase {
  final LessonRepository _repo;
  GetLessonsUseCase(this._repo);
  Future<List<Lesson>> call() => _repo.getAll();
}
```

### Data (implementa domain, conoce fuentes)

```dart
// DTO — serializable, mapea a DB
@freezed
class LessonDto with _$LessonDto {
  const factory LessonDto({...}) = _LessonDto;
  factory LessonDto.fromJson(Map<String, dynamic> json) => _$LessonDtoFromJson(json);
  factory LessonDto.fromEntity(Lesson entity) => ...;
  Lesson toEntity() => ...;
}

// Datasource — SQLite
class LessonLocalDatasource {
  final Database _db;
  // CRUD con sqflite
}

// Repository impl
class LessonRepositoryImpl implements LessonRepository {
  final LessonLocalDatasource _local;
  // Implementación concreta
}
```

### Presentation (cubits + UI)

```dart
// Cubit
class LessonsCubit extends Cubit<LessonsState> {
  final GetLessonsUseCase _getLessons;
  final DeleteLessonUseCase _deleteLesson;

  Future<void> loadLessons() async {
    emit(state.copyWith(status: Status.loading));
    final lessons = await _getLessons();
    emit(state.copyWith(status: Status.success, lessons: lessons));
  }
}

// State
@freezed
class LessonsState with _$LessonsState {
  const factory LessonsState({
    @Default(Status.initial) Status status,
    @Default([]) List<Lesson> lessons,
    String? error,
  }) = _LessonsState;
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
class LessonsModule {
  @singleton
  LessonLocalDatasource datasource() => LessonLocalDatasource();

  @singleton
  LessonRepository repo(LessonLocalDatasource ds) =>
    LessonRepositoryImpl(ds);
}
```

## Base de Datos

### SQLite (sqflite) — datos relacionales

```sql
CREATE TABLE lessons (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  content_md TEXT NOT NULL,
  cover_image_src TEXT,          -- ruta relativa al asset, NULL = sin cover
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);

CREATE TABLE questions (
  id TEXT PRIMARY KEY,
  lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  type TEXT NOT NULL, -- 'multiple_choice' | 'true_false'
  prompt TEXT NOT NULL,
  options TEXT, -- JSON array
  correct_answer TEXT NOT NULL,
  explanation_correct TEXT,
  explanation_incorrect TEXT
);

CREATE TABLE mermaid_charts (
  id TEXT PRIMARY KEY,
  lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  definition TEXT NOT NULL
);

CREATE TABLE assets (
  id TEXT PRIMARY KEY,
  lesson_id TEXT NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  type TEXT NOT NULL, -- 'image' | 'audio'
  src TEXT NOT NULL,
  alt TEXT,
  caption TEXT
);

CREATE TABLE progress (
  lesson_id TEXT PRIMARY KEY REFERENCES lessons(id) ON DELETE CASCADE,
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

CREATE TABLE lesson_collections (
  lesson_id TEXT REFERENCES lessons(id) ON DELETE CASCADE,
  collection_id TEXT REFERENCES collections(id) ON DELETE CASCADE,
  PRIMARY KEY (lesson_id, collection_id)
);

CREATE TABLE favorites (
  lesson_id TEXT PRIMARY KEY REFERENCES lessons(id) ON DELETE CASCADE,
  created_at INTEGER NOT NULL
);

CREATE TABLE lesson_tags (
  lesson_id TEXT REFERENCES lessons(id) ON DELETE CASCADE,
  tag TEXT NOT NULL,
  source TEXT DEFAULT 'manual',  -- 'manual' | 'auto'
  PRIMARY KEY (lesson_id, tag)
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
// Preferencias simples: theme_mode, last_lesson_id, api_key, editor_font_size, etc.
class PreferencesService {
  final SharedPreferences _prefs;
  PreferencesService(this._prefs);

  String? get lastLessonId => _prefs.getString('last_lesson_id');
  set lastLessonId(String? v) => v != null ? _prefs.setString('last_lesson_id', v) : _prefs.remove('last_lesson_id');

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
    GoRoute(path: '/lesson/:id', builder: (_, state) => LessonReaderPage(id: state.pathParameters['id']!)),
    GoRoute(path: '/editor', builder: (_, __) => const EditorPage()),
    GoRoute(path: '/editor/:id', builder: (_, state) => EditorPage(lessonId: state.pathParameters['id'])),
  ],
);
```

## Modelo de Dominio — Lesson

```dart
@freezed
class Lesson with _$Lesson {
  const factory Lesson({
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
  }) = _Lesson;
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
    required String lessonId,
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
