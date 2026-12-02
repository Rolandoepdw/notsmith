import 'package:flutter_test/flutter_test.dart';
import 'package:markdown/markdown.dart' as md;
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

    test('separates a table that follows a paragraph', () {
      const input = 'JS tiene 7 tipos.\n| A | B |\n|---|---|\n| 1 | 2 |';

      final prepared = MarkdownUtils.prepare(input);

      expect(prepared, 'JS tiene 7 tipos.\n\n| A | B |\n|---|---|\n| 1 | 2 |');
      final document = md.Document(
        extensionSet: md.ExtensionSet.gitHubFlavored,
      );
      final nodes = document.parseLines(prepared.split('\n'));
      expect(
        nodes.whereType<md.Element>().any((element) => element.tag == 'table'),
        isTrue,
      );
    });

    test('expands a table written on a single line', () {
      const input =
          '| Capa | Lenguaje | Rol | |---|---|---| | Estructura | HTML | Contenido y semántica | | Presentación | CSS | Estilos y layout | | Comportamiento | **JavaScript** | Lógica e interactividad |';

      final prepared = MarkdownUtils.prepare(input);

      expect(prepared, contains('| Capa | Lenguaje | Rol |'));
      expect(prepared, contains('| --- | --- | --- |'));
      expect(
        prepared,
        contains('| Estructura | HTML | Contenido y semántica |'),
      );
      expect(
        prepared,
        contains(
          '| Comportamiento | **JavaScript** | Lógica e interactividad |',
        ),
      );

      final document = md.Document(
        extensionSet: md.ExtensionSet.gitHubFlavored,
      );
      final nodes = document.parseLines(prepared.split('\n'));
      expect(
        nodes.whereType<md.Element>().any((element) => element.tag == 'table'),
        isTrue,
      );
    });

    test('removes blank lines between list items', () {
      const input = '- Uno\n\n- Dos\n\n- Tres\n';

      expect(MarkdownUtils.normalizeTables(input), '- Uno\n- Dos\n- Tres\n');
    });
  });
}
