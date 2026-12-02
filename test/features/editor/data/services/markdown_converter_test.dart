import 'package:dart_quill_delta/dart_quill_delta.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/features/editor/data/services/markdown_converter.dart';

void main() {
  group('MarkdownConverter', () {
    test('does not escape markdown typed as plain text', () {
      final converter = MarkdownConverter.instance..init();
      final delta = Delta()..insert('# Heading\n\n**bold**\n');

      final markdown = converter.deltaToMarkdown(delta);

      expect(markdown, contains('# Heading'));
      expect(markdown, contains('**bold**'));
    });
  });
}
