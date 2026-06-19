import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';

class MockFavoriteLocalDataSource extends Mock implements FavoriteLocalDataSource {}

void main() {
  group('ToggleFavoriteUseCase', () {
    late MockFavoriteLocalDataSource mockDs;
    late ToggleFavoriteUseCase useCase;

    setUp(() {
      mockDs = MockFavoriteLocalDataSource();
      useCase = ToggleFavoriteUseCase(mockDs);
    });

    test('adds to favorites when not favorite', () async {
      when(() => mockDs.isFavorite('note1')).thenAnswer((_) async => false);
      when(() => mockDs.add('note1')).thenAnswer((_) async {});

      await useCase('note1');

      verify(() => mockDs.isFavorite('note1')).called(1);
      verify(() => mockDs.add('note1')).called(1);
      verifyNever(() => mockDs.remove(any()));
    });

    test('removes from favorites when already favorite', () async {
      when(() => mockDs.isFavorite('note1')).thenAnswer((_) async => true);
      when(() => mockDs.remove('note1')).thenAnswer((_) async {});

      await useCase('note1');

      verify(() => mockDs.isFavorite('note1')).called(1);
      verify(() => mockDs.remove('note1')).called(1);
      verifyNever(() => mockDs.add(any()));
    });
  });
}
