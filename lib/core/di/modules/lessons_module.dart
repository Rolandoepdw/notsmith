import 'package:injectable/injectable.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/lessons/data/datasources/lesson_local_datasource.dart';
import 'package:notsmith/features/lessons/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/lessons/data/datasources/local_datasources.dart';
import 'package:notsmith/features/lessons/data/repositories.dart';
import 'package:notsmith/features/lessons/domain/repositories.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/lesson_reader_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/library_cubit.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';

@module
abstract class LessonsModule {
  @injectable
  LessonLocalDataSource lessonLocalDataSource(DatabaseHelper db) =>
      LessonLocalDataSource(db);

  @injectable
  QuestionLocalDataSource questionLocalDataSource(DatabaseHelper db) =>
      QuestionLocalDataSource(db);

  @injectable
  MermaidLocalDataSource mermaidLocalDataSource(DatabaseHelper db) =>
      MermaidLocalDataSource(db);

  @injectable
  AssetLocalDataSource assetLocalDataSource(DatabaseHelper db) =>
      AssetLocalDataSource(db);

  @injectable
  ProgressLocalDataSource progressLocalDataSource(DatabaseHelper db) =>
      ProgressLocalDataSource(db);

  @injectable
  CollectionLocalDataSource collectionLocalDataSource(DatabaseHelper db) =>
      CollectionLocalDataSource(db);

  @injectable
  FavoriteLocalDataSource favoriteLocalDataSource(DatabaseHelper db) =>
      FavoriteLocalDataSource(db);

  @injectable
  TagLocalDataSource tagLocalDataSource(DatabaseHelper db) =>
      TagLocalDataSource(db);

  @injectable
  LessonRepository lessonRepository(
    LessonLocalDataSource lessonDs,
    QuestionLocalDataSource questionDs,
    MermaidLocalDataSource mermaidDs,
    AssetLocalDataSource assetDs,
    ProgressLocalDataSource progressDs,
    FavoriteLocalDataSource favoriteDs,
    TagLocalDataSource tagDs,
  ) =>
      LessonRepositoryImpl(
        lessonDs: lessonDs,
        questionDs: questionDs,
        mermaidDs: mermaidDs,
        assetDs: assetDs,
        progressDs: progressDs,
        favoriteDs: favoriteDs,
        tagDs: tagDs,
      );

  @injectable
  CollectionRepository collectionRepository(CollectionLocalDataSource ds) =>
      CollectionRepositoryImpl(ds);

  @injectable
  ProgressRepository progressRepository(ProgressLocalDataSource ds) =>
      ProgressRepositoryImpl(ds);

  @injectable
  GetLessonsUseCase getLessonsUseCase(LessonRepository repo) =>
      GetLessonsUseCase(repo);

  @injectable
  GetLessonByIdUseCase getLessonByIdUseCase(LessonRepository repo) =>
      GetLessonByIdUseCase(repo);

  @injectable
  SaveLessonUseCase saveLessonUseCase(LessonRepository repo) =>
      SaveLessonUseCase(repo);

  @injectable
  DeleteLessonUseCase deleteLessonUseCase(LessonRepository repo) =>
      DeleteLessonUseCase(repo);

  @injectable
  GetCollectionsUseCase getCollectionsUseCase(CollectionRepository repo) =>
      GetCollectionsUseCase(repo);

  @injectable
  SearchLessonsUseCase searchLessonsUseCase(LessonRepository repo) =>
      SearchLessonsUseCase(repo);

  @injectable
  ToggleFavoriteUseCase toggleFavoriteUseCase(FavoriteLocalDataSource ds) =>
      ToggleFavoriteUseCase(ds);

  @injectable
  HomeCubit homeCubit(
    GetLessonsUseCase getLessons,
    GetCollectionsUseCase getCollections,
  ) =>
      HomeCubit(
        getLessons: getLessons,
        getCollections: getCollections,
      );

  @injectable
  LessonReaderCubit lessonReaderCubit(
    GetLessonByIdUseCase getLessonById,
  ) =>
      LessonReaderCubit(getLessonById: getLessonById);

  @injectable
  LibraryCubit libraryCubit(
    GetLessonsUseCase getLessons,
    GetCollectionsUseCase getCollections,
  ) =>
      LibraryCubit(
        getLessons: getLessons,
        getCollections: getCollections,
      );
}
