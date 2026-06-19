import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';

class MockAiService extends Mock implements AiService {}

void main() {
  group('AiCubit', () {
    late MockAiService mockAiService;
    late AiCubit cubit;

    setUp(() {
      mockAiService = MockAiService();
      cubit = AiCubit(aiService: mockAiService);
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is idle', () {
      expect(cubit.state.whenOrNull(idle: () => true), true);
    });

    test('sendPrompt emits loading then responding on success', () async {
      when(() => mockAiService.sendPrompt(
        prompt: any(named: 'prompt'),
        currentContent: any(named: 'currentContent'),
      )).thenAnswer((_) async => AiResponse(
        content: 'AI response',
        changeDescription: 'Test',
      ));

      await cubit.sendPrompt('Test prompt', 'Current content');

      expect(cubit.state.whenOrNull(responding: (r) => r.content), 'AI response');
    });

    test('sendPrompt emits error on failure', () async {
      when(() => mockAiService.sendPrompt(
        prompt: any(named: 'prompt'),
        currentContent: any(named: 'currentContent'),
      )).thenThrow(Exception('Network error'));

      await cubit.sendPrompt('Test prompt', 'Current content');

      expect(cubit.state.whenOrNull(error: (e) => e), contains('Network error'));
    });

    test('applyChanges emits idle', () {
      cubit.applyChanges();
      expect(cubit.state.whenOrNull(idle: () => true), true);
    });

    test('discardChanges emits idle', () {
      cubit.discardChanges();
      expect(cubit.state.whenOrNull(idle: () => true), true);
    });
  });
}
