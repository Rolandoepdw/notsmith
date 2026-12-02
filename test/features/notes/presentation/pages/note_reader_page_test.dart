import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/entities/progress.dart';
import 'package:notsmith/features/notes/domain/repositories.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart';
import 'package:notsmith/features/notes/presentation/pages/note_reader_page.dart';

class MockGetNoteByIdUseCase extends Mock implements GetNoteByIdUseCase {}

class MockProgressRepository extends Mock implements ProgressRepository {}

class ProgressFake extends Fake implements Progress {}

void main() {
  testWidgets('restores the last scroll position', (tester) async {
    registerFallbackValue(ProgressFake());
    final getNote = MockGetNoteByIdUseCase();
    final progress = MockProgressRepository();
    when(() => progress.save(any())).thenAnswer((_) async {});

    final content = List.generate(
      80,
      (i) => 'Paragraph $i with some content.',
    ).join('\n\n');
    final note = Note(
      id: '1',
      title: 'Long',
      contentMd: content,
      progress: const Progress(
        noteId: '1',
        questionsAnswered: 70,
        totalQuestions: 100,
        readingPosition: 50,
      ),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    when(() => getNote('1')).thenAnswer((_) async => note);

    final cubit = NoteReaderCubit(
      getNoteById: getNote,
      progressRepository: progress,
    );

    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: const MaterialApp(home: NoteReaderPage(noteId: '1')),
      ),
    );
    await tester.pumpAndSettle();

    final scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    final fraction =
        scrollable.position.pixels / scrollable.position.maxScrollExtent;

    expect(fraction, closeTo(0.5, 0.05));
    expect(find.text('Read 70%'), findsOneWidget);

    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator).first,
    );
    expect(bar.value, closeTo(0.5, 0.05));
    await cubit.close();
  });
}
