---
title: Sección 2 — Base de Datos y Datos
description: SQLite helper, datasources, repositories, migraciones, models DTO
status: ready
---

# Tasks — Sección 2: Base de Datos y Datos

## 2.1 SQLite Helper

- [x] Crear `lib/core/database/database_helper.dart`:
  - Singleton `DatabaseHelper`
  - `Future<Database> get database` getter
  - `_initDB()` con todas las tablas (lessons, questions, mermaid_charts, assets, progress, collections, lesson_collections, favorites, lesson_tags, users, backups)
  - Versión de DB = 1
  - `onCreate` con todos los CREATE TABLE
  - `onUpgrade` para migraciones futuras

## 2.2 Models (DTOs)

- [ ] Crear `lib/features/lessons/data/models/lesson_dto.dart`:
  - `LessonDto` con freezed + json_serializable
  - Campos: id, title, contentMd, coverImageSrc, createdAt, updatedAt
  - `fromJson()`, `toJson()`, `fromEntity()`, `toEntity()`
- [ ] Crear `lib/features/lessons/data/models/question_dto.dart`:
  - `QuestionDto` con freezed
  - Campos: id, lessonId, type, prompt, options (JSON), correctAnswer, explanationCorrect, explanationIncorrect
- [ ] Crear `lib/features/lessons/data/models/mermaid_chart_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/asset_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/progress_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/collection_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/lesson_collection_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/favorite_dto.dart`
- [ ] Crear `lib/features/lessons/data/models/lesson_tag_dto.dart`
- [ ] Crear `lib/features/auth/data/models/user_dto.dart`
- [ ] Crear `lib/features/auth/data/models/backup_dto.dart`

## 2.3 Datasources

- [ ] Crear `lib/features/lessons/data/datasources/lesson_local_datasource.dart`:
  - CRUD completo para lessons
  - Queries: getAll, getById, getByCollection, getFavorites, search (FTS5)
  - Insert, update, delete
- [ ] Crear `lib/features/lessons/data/datasources/question_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/mermaid_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/asset_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/progress_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/collection_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/favorite_local_datasource.dart`
- [ ] Crear `lib/features/lessons/data/datasources/tag_local_datasource.dart`
- [ ] Crear `lib/features/auth/data/datasources/user_local_datasource.dart`
- [ ] Crear `lib/features/auth/data/datasources/backup_local_datasource.dart`

## 2.4 Repositories (Domain)

- [ ] Crear interfaces abstractas en `lib/features/lessons/domain/repositories/`:
  - `LessonRepository`
  - `CollectionRepository`
  - `ProgressRepository`
- [ ] Crear `lib/features/auth/domain/repositories/auth_repository.dart`
- [ ] Crear `lib/features/auth/domain/repositories/backup_repository.dart`

## 2.5 Repositories (Data impl)

- [ ] Crear `lib/features/lessons/data/repositories/lesson_repository_impl.dart`
- [ ] Crear `lib/features/lessons/data/repositories/collection_repository_impl.dart`
- [ ] Crear `lib/features/lessons/data/repositories/progress_repository_impl.dart`
- [ ] Crear `lib/features/auth/data/repositories/auth_repository_impl.dart`
- [ ] Crear `lib/features/auth/data/repositories/backup_repository_impl.dart`

## 2.6 Use Cases

- [ ] Crear `lib/features/lessons/domain/use_cases/`:
  - `get_lessons_use_case.dart`
  - `get_lesson_by_id_use_case.dart`
  - `save_lesson_use_case.dart`
  - `delete_lesson_use_case.dart`
  - `get_collections_use_case.dart`
  - `create_collection_use_case.dart`
  - `toggle_favorite_use_case.dart`
  - `search_lessons_use_case.dart`
  - `update_progress_use_case.dart`

## 2.7 DI Modules

- [ ] Crear `lib/core/di/modules/database_module.dart`:
  - Registrar `DatabaseHelper` como singleton
- [ ] Crear `lib/core/di/modules/lessons_module.dart`:
  - Registrar datasources, repositories, use cases de lessons
- [ ] Crear `lib/core/di/modules/auth_module.dart`:
  - Registrar datasources, repositories, use cases de auth
- [ ] Ejecutar `dart run build_runner build` para regenerar injectable config

## 2.8 Verificación

- [ ] `flutter analyze` — 0 issues
- [ ] `flutter test` — pasa
- [ ] Commit: `feat(section-2): Database layer and data models`
