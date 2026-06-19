import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/lessons/domain/entities/collection.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/use_cases.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';

class MockGetLessonsUseCase extends Mock implements GetLessonsUseCase {}
class MockGetCollectionsUseCase extends Mock implements GetCollectionsUseCase {}

class LessonFake extends Fake implements Lesson {}
class CollectionFake extends Fake implements Collection {}

void main() {
  group('HomeCubit', () {
    late MockGetLessonsUseCase mockGetLessons;
    late MockGetCollectionsUseCase mockGetCollections;
    late HomeCubit cubit;

    setUpAll(() {
      registerFallbackValue(LessonFake());
      registerFallbackValue(CollectionFake());
    });

    setUp(() {
      mockGetLessons = MockGetLessonsUseCase();
      mockGetCollections = MockGetCollectionsUseCase();
      cubit = HomeCubit(
        getLessons: mockGetLessons,
        getCollections: mockGetCollections,
      );
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is correct', () {
      expect(cubit.state.status, HomeStatus.initial);
      expect(cubit.state.lessons, isEmpty);
      expect(cubit.state.collections, isEmpty);
      expect(cubit.state.favorites, isEmpty);
    });

    group('load', () {
      test('emits loading then success with lessons and collections', () async {
        final lessons = [
          Lesson(
            id: '1',
            title: 'Note 1',
            contentMd: 'Content 1',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Lesson(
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

        when(() => mockGetLessons()).thenAnswer((_) async => lessons);
        when(() => mockGetCollections()).thenAnswer((_) async => collections);

        await cubit.load();

        expect(cubit.state.status, HomeStatus.success);
        expect(cubit.state.lessons.length, 2);
        expect(cubit.state.lessons[0].id, '1');
        expect(cubit.state.lessons[0].title, 'Note 1');
        expect(cubit.state.lessons[1].isFavorite, true);
        expect(cubit.state.collections.length, 1);
        expect(cubit.state.collections[0].name, 'Collection 1');
        expect(cubit.state.favorites.length, 1);
        expect(cubit.state.favorites[0].id, '2');

        verify(() => mockGetLessons()).called(1);
        verify(() => mockGetCollections()).called(1);
      });

      test('emits error when getLessons throws', () async {
        when(() => mockGetLessons()).thenThrow(Exception('DB error'));
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.status, HomeStatus.error);
        expect(cubit.state.error, contains('DB error'));
      });

      test('emits error when getCollections throws', () async {
        when(() => mockGetLessons()).thenAnswer((_) async => []);
        when(() => mockGetCollections()).thenThrow(Exception('DB error'));

        await cubit.load();

        expect(cubit.state.status, HomeStatus.error);
        expect(cubit.state.error, contains('DB error'));
      });

      test('filters favorites correctly', () async {
        final lessons = [
          Lesson(
            id: '1',
            title: 'Note 1',
            contentMd: 'Content',
            isFavorite: false,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Lesson(
            id: '2',
            title: 'Note 2',
            contentMd: 'Content',
            isFavorite: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          Lesson(
            id: '3',
            title: 'Note 3',
            contentMd: 'Content',
            isFavorite: true,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ];

        when(() => mockGetLessons()).thenAnswer((_) async => lessons);
        when(() => mockGetCollections()).thenAnswer((_) async => []);

        await cubit.load();

        expect(cubit.state.favorites.length, 2);
        expect(cubit.state.favorites.every((l) => l.isFavorite), true);
      });
    });
  });
}
