import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/core/utils/markdown_utils.dart';

void main() {
  group('MarkdownUtils.unescape', () {
    test('unescapes headings, bold, blockquotes and rules', () {
      const input = r'''\# Title

\> \*\*Bold\*\*

\-\-\-''';

      expect(MarkdownUtils.unescape(input), '# Title\n\n> **Bold**\n\n---');
    });

    test('keeps escapes inside real code fences', () {
      const input = r'''```regex
\d+\.\d+
```''';

      expect(MarkdownUtils.unescape(input), input);
    });

    test('unescapes code fences produced by the old serializer', () {
      const input = r'''\`\`\`mermaid
A\[Start\]
\`\`\`''';

      expect(MarkdownUtils.unescape(input), '```mermaid\nA[Start]\n```');
    });

    test('leaves plain text untouched', () {
      expect(MarkdownUtils.unescape('Hello world'), 'Hello world');
    });

    test('removes blank lines inside a table', () {
      const input = '| Capa | Rol |\n\n|---|---|\n\n| HTML | Estructura |\n';

      expect(
        MarkdownUtils.normalizeTables(input),
        '| Capa | Rol |\n|---|---|\n| HTML | Estructura |\n',
      );
    });

    test('unescapes pipes in tables', () {
      expect(MarkdownUtils.unescape(r'\| A \| B \|'), '| A | B |');
    });

    test('removes blank lines between list items', () {
      const input = '- Uno\n\n- Dos\n\n- Tres\n';

      expect(MarkdownUtils.normalizeTables(input), '- Uno\n- Dos\n- Tres\n');
    });
  });
}
