import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';

class MockGetNotesUseCase extends Mock implements GetNotesUseCase {}
class MockGetCollectionsUseCase extends Mock implements GetCollectionsUseCase {}
class MockDeleteNoteUseCase extends Mock implements DeleteNoteUseCase {}
class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}

class NoteFake extends Fake implements Note {}
class CollectionFake extends Fake implements Collection {}

void main() {
  group('HomeCubit', () {
    late MockGetNotesUseCase mockGetNotes;
    late MockGetCollectionsUseCase mockGetCollections;
    late MockDeleteNoteUseCase mockDeleteNote;
    late MockToggleFavoriteUseCase mockToggleFavorite;
    late HomeCubit cubit;

    setUpAll(() {
      registerFallbackValue(NoteFake());
      registerFallbackValue(CollectionFake());
    });

    setUp(() {
      mockGetNotes = MockGetNotesUseCase();
      mockGetCollections = MockGetCollectionsUseCase();
      mockDeleteNote = MockDeleteNoteUseCase();
      mockToggleFavorite = MockToggleFavoriteUseCase();
      cubit = HomeCubit(
        getNotes: mockGetNotes,
        getCollections: mockGetCollections,
        deleteNote: mockDeleteNote,
        toggleFavorite: mockToggleFavorite,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is correct', () {
      expect(cubit.state.status, HomeStatus.initial);
      expect(cubit.state.notes, isEmpty);
      expect(cubit.state.collections, isEmpty);
      expect(cubit.state.favorites, isEmpty);
    });

    group('mutations', () {
      test('toggleFavorite calls the use case and reloads', () async {
        when(() => mockToggleFavorite('1')).thenAnswer((_) async {});
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.toggleFavorite('1');

        verify(() => mockToggleFavorite('1')).called(1);
        verify(() => mockGetNotes()).called(1);
        expect(cubit.state.status, HomeStatus.success);
      });

      test('deleteNote calls the use case and reloads', () async {
        when(() => mockDeleteNote('1')).thenAnswer((_) async {});
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.deleteNote('1');

        verify(() => mockDeleteNote('1')).called(1);
        verify(() => mockGetNotes()).called(1);
        expect(cubit.state.status, HomeStatus.success);
      });

      test('mutation failure emits error', () async {
        when(() => mockDeleteNote('1')).thenThrow(Exception('delete failed'));

        await cubit.deleteNote('1');

        expect(cubit.state.status, HomeStatus.error);
        expect(cubit.state.error, contains('delete failed'));
      });
    });

    group('load', () {
      test('emits loading then success with notes and collections', () async {
        final notes = [
          Note(
            id: '1',
            title: 'Note 1',
            contentMd: 'Content 1',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Note(
            id: '2',
            title: 'Note 2',
            contentMd: 'Content 2',
            isFavorite: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ];
        final collections = [
          Collection(
            id: 'c1',
            name: 'Collection 1',
            createdAt: DateTime.now(),
          ),
        ];

        when(() => mockGetNotes()).thenAnswer((_) async => notes);
        when(() => mockGetCollections()).thenAnswer((_) async => collections);

        await cubit.load();

        expect(cubit.state.status, HomeStatus.success);
        expect(cubit.state.notes.length, 2);
        expect(cubit.state.notes[0].id, '1');
        expect(cubit.state.notes[0].title, 'Note 1');
        expect(cubit.state.notes[1].isFavorite, true);
        expect(cubit.state.collections.length, 1);
        expect(cubit.state.collections[0].name, 'Collection 1');
        expect(cubit.state.favorites.length, 1);
        expect(cubit.state.favorites[0].id, '2');

        verify(() => mockGetNotes()).called(1);
        verify(() => mockGetCollections()).called(1);
      });

      test('emits error when getNotes throws', () async {
        when(() => mockGetNotes()).thenThrow(Exception('DB error'));
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.status, HomeStatus.error);
        expect(cubit.state.error, contains('DB error'));
      });

      test('emits error when getCollections throws', () async {
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenThrow(Exception('DB error'));

        await cubit.load();

        expect(cubit.state.status, HomeStatus.error);
        expect(cubit.state.error, contains('DB error'));
      });

      test('filters favorites correctly', () async {
        final notes = [
          Note(
            id: '1',
            title: 'Note 1',
            contentMd: 'Content',
            isFavorite: false,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Note(
            id: '2',
            title: 'Note 2',
            contentMd: 'Content',
            isFavorite: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Note(
            id: '3',
            title: 'Note 3',
            contentMd: 'Content',
            isFavorite: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ];

        when(() => mockGetNotes()).thenAnswer((_) async => notes);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.favorites.length, 2);
        expect(cubit.state.favorites.every((l) => l.isFavorite), true);
      });
    });
  });
}
