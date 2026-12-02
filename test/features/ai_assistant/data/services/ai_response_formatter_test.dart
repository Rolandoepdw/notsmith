import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_response_formatter.dart';

void main() {
  group('AiResponseFormatter', () {
    test('keeps only the first Mermaid block for diagram requests', () {
      const prompt = 'Create a Mermaid diagram for these concepts';
      const content = '''
Here is an introduction.

```mermaid
flowchart LR
  A --> B
```

This diagram works because...

## Alternative B
```mermaid
flowchart TD
  C --> D
```

In summary, both work.
''';

      expect(
        AiResponseFormatter.finalize(prompt, content),
        '```mermaid\nflowchart LR\n  A --> B\n```',
      );
    });

    test('detects Spanish diagram requests', () {
      expect(
        AiResponseFormatter.finalize(
          'Dame un diagrama de esto',
          '```mermaid\ngraph TD\nA-->B\n```',
        ),
        '```mermaid\ngraph TD\nA-->B\n```',
      );
    });

    test('leaves non-diagram responses unchanged', () {
      const content = 'A normal answer with **Markdown**.';
      expect(
        AiResponseFormatter.finalize('Improve this note', content),
        content,
      );
    });
  });
}
