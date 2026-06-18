import 'package:notsmith/features/lessons/data/datasources/lesson_local_datasource.dart';
import 'package:notsmith/features/lessons/data/datasources/local_datasources.dart';
import 'package:notsmith/features/lessons/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/lessons/data/models/collection_dto.dart';
import 'package:notsmith/features/lessons/data/models/lesson_dto.dart';
import 'package:notsmith/features/lessons/data/models/progress_dto.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/progress.dart';
import 'package:notsmith/features/lessons/domain/repositories.dart';

class LessonRepositoryImpl implements LessonRepository {
  final LessonLocalDataSource _lessonDs;
  final QuestionLocalDataSource _questionDs;
  final MermaidLocalDataSource _mermaidDs;
  final AssetLocalDataSource _assetDs;
  final ProgressLocalDataSource _progressDs;
  final FavoriteLocalDataSource _favoriteDs;
  final TagLocalDataSource _tagDs;

  LessonRepositoryImpl({
    required LessonLocalDataSource lessonDs,
    required QuestionLocalDataSource questionDs,
    required MermaidLocalDataSource mermaidDs,
    required AssetLocalDataSource assetDs,
    required ProgressLocalDataSource progressDs,
    required FavoriteLocalDataSource favoriteDs,
    required TagLocalDataSource tagDs,
  })  : _lessonDs = lessonDs,
        _questionDs = questionDs,
        _mermaidDs = mermaidDs,
        _assetDs = assetDs,
        _progressDs = progressDs,
        _favoriteDs = favoriteDs,
        _tagDs = tagDs;

  @override
  Future<List<Lesson>> getAll() async {
    final dtos = await _lessonDs.getAll();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<Lesson?> getById(String id) async {
    final dto = await _lessonDs.getById(id);
    if (dto == null) return null;
    return dto.toEntity();
  }

  @override
  Future<List<Lesson>> getByCollection(String collectionId) async {
    final dtos = await _lessonDs.getByCollection(collectionId);
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<List<Lesson>> getFavorites() async {
    final dtos = await _lessonDs.getFavorites();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<List<Lesson>> search(String query) async {
    final dtos = await _lessonDs.search(query);
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<void> save(Lesson lesson) async {
    final dto = LessonDto(
      id: lesson.id,
      title: lesson.title,
      contentMd: lesson.contentMd,
      coverImageSrc: lesson.coverImageSrc,
      createdAt: lesson.createdAt,
      updatedAt: DateTime.now(),
    );
    await _lessonDs.insert(dto);
  }

  @override
  Future<void> delete(String id) async {
    await _lessonDs.delete(id);
  }
}

class CollectionRepositoryImpl implements CollectionRepository {
  final CollectionLocalDataSource _ds;

  CollectionRepositoryImpl(this._ds);

  @override
  Future<List<Collection>> getAll() async {
    final dtos = await _ds.getAll();
    return dtos.map((d) => d.toEntity()).toList();
  }

  @override
  Future<void> create(Collection collection) async {
    final dto = CollectionDto(
      id: collection.id,
      name: collection.name,
      icon: collection.icon,
      color: collection.color,
      sortOrder: collection.sortOrder,
      createdAt: collection.createdAt.millisecondsSinceEpoch,
    );
    await _ds.insert(dto);
  }

  @override
  Future<void> delete(String id) => _ds.delete(id);
}

class ProgressRepositoryImpl implements ProgressRepository {
  final ProgressLocalDataSource _ds;

  ProgressRepositoryImpl(this._ds);

  @override
  Future<Progress?> getByLessonId(String lessonId) async {
    final dto = await _ds.getByNoteId(lessonId);
    return dto?.toEntity();
  }

  @override
  Future<void> save(Progress progress) async {
    final dto = ProgressDto(
      lessonId: progress.lessonId,
      questionsAnswered: progress.questionsAnswered,
      totalQuestions: progress.totalQuestions,
      completed: progress.completed,
      lastOpenedAt: progress.lastOpenedAt?.millisecondsSinceEpoch,
      readingTimeSeconds: progress.readingTimeSeconds,
    );
    await _ds.insert(dto);
  }
}
