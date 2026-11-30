import 'package:injectable/injectable.dart';
import 'package:notsmith/core/database/database_helper.dart';
import 'package:notsmith/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/question_local_datasource.dart';
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/data/repositories.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/library_cubit.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';

@module
abstract class NotesModule {
  @injectable
  NoteLocalDataSource noteLocalDataSource(DatabaseHelper db) =>
      NoteLocalDataSource(db);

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
  NoteRepository noteRepository(
    NoteLocalDataSource noteDs,
    QuestionLocalDataSource questionDs,
    MermaidLocalDataSource mermaidDs,
    AssetLocalDataSource assetDs,
    ProgressLocalDataSource progressDs,
    FavoriteLocalDataSource favoriteDs,
    TagLocalDataSource tagDs,
  ) =>
      NoteRepositoryImpl(
        noteDs: noteDs,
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
  GetNotesUseCase getNotesUseCase(NoteRepository repo) =>
      GetNotesUseCase(repo);

  @injectable
  GetNoteByIdUseCase getNoteByIdUseCase(NoteRepository repo) =>
      GetNoteByIdUseCase(repo);

  @injectable
  SaveNoteUseCase saveNoteUseCase(NoteRepository repo) =>
      SaveNoteUseCase(repo);

  @injectable
  DeleteNoteUseCase deleteNoteUseCase(NoteRepository repo) =>
      DeleteNoteUseCase(repo);

  @injectable
  GetCollectionsUseCase getCollectionsUseCase(CollectionRepository repo) =>
      GetCollectionsUseCase(repo);

  @injectable
  SearchNotesUseCase searchNotesUseCase(NoteRepository repo) =>
      SearchNotesUseCase(repo);

  @injectable
  ToggleFavoriteUseCase toggleFavoriteUseCase(FavoriteLocalDataSource ds) =>
      ToggleFavoriteUseCase(ds);

  @injectable
  HomeCubit homeCubit(
    GetNotesUseCase getNotes,
    GetCollectionsUseCase getCollections,
    DeleteNoteUseCase deleteNote,
    ToggleFavoriteUseCase toggleFavorite,
  ) =>
      HomeCubit(
        getNotes: getNotes,
        getCollections: getCollections,
        deleteNote: deleteNote,
        toggleFavorite: toggleFavorite,
      );

  @injectable
  NoteReaderCubit noteReaderCubit(
    GetNoteByIdUseCase getNoteById,
  ) =>
      NoteReaderCubit(getNoteById: getNoteById);

  @injectable
  LibraryCubit libraryCubit(
    GetNotesUseCase getNotes,
    GetCollectionsUseCase getCollections,
    DeleteNoteUseCase deleteNote,
    ToggleFavoriteUseCase toggleFavorite,
  ) =>
      LibraryCubit(
        getNotes: getNotes,
        getCollections: getCollections,
        deleteNote: deleteNote,
        toggleFavorite: toggleFavorite,
      );
}
