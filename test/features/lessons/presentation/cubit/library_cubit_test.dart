import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';
import 'package:notsmith/features/lessons/presentation/cubit/library_cubit.dart';

class MockGetLessonsUseCase extends Mock implements GetLessonsUseCase {}
class MockGetCollectionsUseCase extends Mock implements GetCollectionsUseCase {}
class LessonFake extends Fake implements Lesson {}
class CollectionFake extends Fake implements Collection {}

void main() {
  group('LibraryCubit', () {
    late MockGetLessonsUseCase mockGetLessons;
    late MockGetCollectionsUseCase mockGetCollections;
    late LibraryCubit cubit;

    setUpAll(() {
      registerFallbackValue(LessonFake());
      registerFallbackValue(CollectionFake());
    });

    setUp(() {
      mockGetLessons = MockGetLessonsUseCase();
      mockGetCollections = MockGetCollectionsUseCase();
      cubit = LibraryCubit(
        getLessons: mockGetLessons,
        getCollections: mockGetCollections,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is correct', () {
      expect(cubit.state.status, LibraryStatus.initial);
      expect(cubit.state.lessons, isEmpty);
      expect(cubit.state.collections, isEmpty);
    });

    group('load', () {
      test('emits success with lessons and collections', () async {
        final lessons = [
          Lesson(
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

        when(() => mockGetLessons()).thenAnswer((_) async => lessons);
        when(() => mockGetCollections()).thenAnswer((_) async => collections);

        await cubit.load();

        expect(cubit.state.status, LibraryStatus.success);
        expect(cubit.state.lessons.length, 1);
        expect(cubit.state.collections.length, 1);

        verify(() => mockGetLessons()).called(1);
        verify(() => mockGetCollections()).called(1);
      });

      test('emits error when getLessons throws', () async {
        when(() => mockGetLessons()).thenThrow(Exception('DB error'));
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.status, LibraryStatus.error);
      });

      test('emits error when getCollections throws', () async {
        when(() => mockGetLessons()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenThrow(Exception('DB error'));

        await cubit.load();

        expect(cubit.state.status, LibraryStatus.error);
      });
    });
  });
}
