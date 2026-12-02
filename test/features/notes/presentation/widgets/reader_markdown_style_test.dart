import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:notsmith/features/notes/presentation/widgets/reader_markdown_style.dart';

void main() {
  testWidgets('reader Markdown theme renders tables', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MarkdownBody(
            data: '| Tipo | Ejemplo |\n|---|---|\n| string | "hola" |',
            extensionSet: md.ExtensionSet.gitHubFlavored,
            styleSheet: readerMarkdownStyleSheet(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(Table), findsOneWidget);
  });
}
