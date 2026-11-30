import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/notes/domain/entities/collection.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/library_cubit.dart';

class MockGetNotesUseCase extends Mock implements GetNotesUseCase {}
class MockGetCollectionsUseCase extends Mock implements GetCollectionsUseCase {}
class MockDeleteNoteUseCase extends Mock implements DeleteNoteUseCase {}
class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}
class NoteFake extends Fake implements Note {}
class CollectionFake extends Fake implements Collection {}

void main() {
  group('LibraryCubit', () {
    late MockGetNotesUseCase mockGetNotes;
    late MockGetCollectionsUseCase mockGetCollections;
    late MockDeleteNoteUseCase mockDeleteNote;
    late MockToggleFavoriteUseCase mockToggleFavorite;
    late LibraryCubit cubit;

    setUpAll(() {
      registerFallbackValue(NoteFake());
      registerFallbackValue(CollectionFake());
    });

    setUp(() {
      mockGetNotes = MockGetNotesUseCase();
      mockGetCollections = MockGetCollectionsUseCase();
      mockDeleteNote = MockDeleteNoteUseCase();
      mockToggleFavorite = MockToggleFavoriteUseCase();
      cubit = LibraryCubit(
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
      expect(cubit.state.status, LibraryStatus.initial);
      expect(cubit.state.notes, isEmpty);
      expect(cubit.state.collections, isEmpty);
    });

    group('mutations', () {
      test('toggleFavorite calls the use case and reloads', () async {
        when(() => mockToggleFavorite('1')).thenAnswer((_) async {});
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.toggleFavorite('1');

        verify(() => mockToggleFavorite('1')).called(1);
        verify(() => mockGetNotes()).called(1);
        expect(cubit.state.status, LibraryStatus.success);
      });

      test('deleteNote calls the use case and reloads', () async {
        when(() => mockDeleteNote('1')).thenAnswer((_) async {});
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.deleteNote('1');

        verify(() => mockDeleteNote('1')).called(1);
        verify(() => mockGetNotes()).called(1);
        expect(cubit.state.status, LibraryStatus.success);
      });
    });

    group('load', () {
      test('emits success with notes and collections', () async {
        final notes = [
          Note(
            id: '1',
            title: 'Note 1',
            contentMd: 'Content 1',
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

        expect(cubit.state.status, LibraryStatus.success);
        expect(cubit.state.notes.length, 1);
        expect(cubit.state.collections.length, 1);

        verify(() => mockGetNotes()).called(1);
        verify(() => mockGetCollections()).called(1);
      });

      test('emits error when getNotes throws', () async {
        when(() => mockGetNotes()).thenThrow(Exception('DB error'));
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.status, LibraryStatus.error);
      });

      test('emits error when getCollections throws', () async {
        when(() => mockGetNotes()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenThrow(Exception('DB error'));

        await cubit.load();

        expect(cubit.state.status, LibraryStatus.error);
      });
    });
  });
}
