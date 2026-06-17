import 'package:notsmith/features/lessons/data/datasources/lesson_local_datasource.dart';
import 'package:notsmith/features/lessons/data/datasources/local_datasources.dart';
import 'package:notsmith/features/lessons/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/progress.dart';
import 'package:notsmith/features/lessons/domain/repositories.dart';

import 'models/lesson_dto.dart';

class LessonRepositoryImpl implements LessonRepository {
  final LessonLocalDataSource _lessonDs;
  final QuestionLocalDataSource _questionDs;
  final MermaidLocalDataSource _mermaidDs;
  final AssetLocalDataSource _assetDs;
  final ProgressLocalDataSource _progressDs;
  final FavoriteLocalDataSource _favoriteDs;
  final TagLocalDataSource _tagDs;

  LessonRepositoryImpl({
    required this._lessonDs,
    required this._questionDs,
    required this._mermaidDs,
    required this._assetDs,
    required this._progressDs,
    required this._favoriteDs,
    required this._tagDs,
  });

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
    // TODO: Implement full save with relations
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) async {
    await _lessonDs.delete(id);
  }
}

class CollectionRepositoryImpl implements CollectionRepository {
  // TODO: Implement
  @override
  Future<List<Collection>> getAll() => throw UnimplementedError();
  @override
  Future<void> create(Collection collection) => throw UnimplementedError();
  @override
  Future<void> delete(String id) => throw UnimplementedError();
}

class ProgressRepositoryImpl implements ProgressRepository {
  // TODO: Implement
  @override
  Future<Progress?> getByLessonId(String lessonId) => throw UnimplementedError();
  @override
  Future<void> save(Progress progress) => throw UnimplementedError();
}
