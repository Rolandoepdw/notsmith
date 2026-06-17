import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/progress.dart';

abstract class LessonRepository {
  Future<List<Lesson>> getAll();
  Future<Lesson?> getById(String id);
  Future<List<Lesson>> getByCollection(String collectionId);
  Future<List<Lesson>> getFavorites();
  Future<List<Lesson>> search(String query);
  Future<void> save(Lesson lesson);
  Future<void> delete(String id);
}

abstract class CollectionRepository {
  Future<List<Collection>> getAll();
  Future<void> create(Collection collection);
  Future<void> delete(String id);
}

abstract class ProgressRepository {
  Future<Progress?> getByLessonId(String lessonId);
  Future<void> save(Progress progress);
}
