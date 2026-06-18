import 'package:notsmith/features/lessons/data/datasources/local_datasources.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/repositories.dart';

class GetLessonsUseCase {
  final LessonRepository _repo;
  GetLessonsUseCase(this._repo);
  Future<List<Lesson>> call() => _repo.getAll();
}

class GetLessonByIdUseCase {
  final LessonRepository _repo;
  GetLessonByIdUseCase(this._repo);
  Future<Lesson?> call(String id) => _repo.getById(id);
}

class SaveLessonUseCase {
  final LessonRepository _repo;
  SaveLessonUseCase(this._repo);
  Future<void> call(Lesson lesson) => _repo.save(lesson);
}

class DeleteLessonUseCase {
  final LessonRepository _repo;
  DeleteLessonUseCase(this._repo);
  Future<void> call(String id) => _repo.delete(id);
}

class GetCollectionsUseCase {
  final CollectionRepository _repo;
  GetCollectionsUseCase(this._repo);
  Future<List<Collection>> call() => _repo.getAll();
}

class SearchLessonsUseCase {
  final LessonRepository _repo;
  SearchLessonsUseCase(this._repo);
  Future<List<Lesson>> call(String query) => _repo.search(query);
}

class ToggleFavoriteUseCase {
  final FavoriteLocalDataSource _ds;
  ToggleFavoriteUseCase(this._ds);
  Future<void> call(String noteId) async {
    final isFav = await _ds.isFavorite(noteId);
    if (isFav) {
      await _ds.remove(noteId);
    } else {
      await _ds.add(noteId);
    }
  }
}
