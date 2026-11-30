import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';

void main() {
  group('AiService', () {
    test('is not configured without a key and model', () {
      final service = AiService.instance;
      service.configure(apiKey: '', providerName: 'OpenRouter', model: '');

      expect(service.isConfigured, isFalse);
    });

    test('registers OpenCode Go as a provider', () {
      expect(AiProviders.getByName('OpenCode Go').name, 'OpenCode Go');
      expect(AiProviders.openCodeGo.baseUrl,
          'https://opencode.ai/zen/go/v1');
    });

    test('restores provider, key and model from preferences', () async {
      SharedPreferences.setMockInitialValues({
        'ai_provider': 'DeepSeek',
        'ai_key_DeepSeek': 'sk-test',
        'ai_model_DeepSeek': 'deepseek-chat',
      });
      final prefs = await SharedPreferences.getInstance();
      final service = AiService.instance;

      await service.loadFromPrefs(prefs);

      expect(service.isConfigured, isTrue);
      expect(service.provider.name, 'DeepSeek');
      expect(service.model, 'deepseek-chat');
    });

    test('fails clearly when sending without configuration', () async {
      final service = AiService.instance;
      service.configure(apiKey: '', providerName: 'OpenRouter', model: '');

      expect(
        () => service.sendPrompt(prompt: 'Hi', currentContent: ''),
        throwsA(isA<Exception>()),
      );
    });
  });
}
