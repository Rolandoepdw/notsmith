import 'package:flutter_test/flutter_test.dart';
import 'package:notsmith/features/lessons/domain/entities/content_segment.dart';
import 'package:notsmith/features/lessons/domain/services/shortcode_parser.dart';

void main() {
  group('ShortcodeParser', () {
    test('parses question shortcode', () {
      const md = 'Hello {{question:q1}} world';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 3);
      expect(segments[0], isA<TextSegment>());
      expect(segments[0].whenOrNull(text: (t) => t), 'Hello ');
      expect(segments[1], isA<QuestionSegment>());
      expect(segments[1].whenOrNull(question: (id) => id), 'q1');
      expect(segments[2], isA<TextSegment>());
      expect(segments[2].whenOrNull(text: (t) => t), ' world');
    });

    test('parses mermaid shortcode', () {
      const md = 'Diagram: {{mermaid:chart1}}';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 2);
      expect(segments[1], isA<MermaidSegment>());
      expect(segments[1].whenOrNull(mermaid: (id) => id), 'chart1');
    });

    test('parses image shortcode', () {
      const md = 'Image: {{image:img1}}';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 2);
      expect(segments[1], isA<ImageSegment>());
      expect(segments[1].whenOrNull(image: (id) => id), 'img1');
    });

    test('parses audio shortcode', () {
      const md = 'Audio: {{audio:snd1}}';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 2);
      expect(segments[1], isA<AudioSegment>());
      expect(segments[1].whenOrNull(audio: (id) => id), 'snd1');
    });

    test('parses multiple shortcodes', () {
      const md = 'Text {{question:q1}} more {{mermaid:ch1}} end';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 5);
      expect(segments[0], isA<TextSegment>());
      expect(segments[1], isA<QuestionSegment>());
      expect(segments[2], isA<TextSegment>());
      expect(segments[3], isA<MermaidSegment>());
      expect(segments[4], isA<TextSegment>());
    });

    test('plain text without shortcodes', () {
      const md = 'Just plain text';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 1);
      expect(segments[0], isA<TextSegment>());
      expect(segments[0].whenOrNull(text: (t) => t), 'Just plain text');
    });

    test('empty text returns empty list', () {
      const md = '';
      final segments = ShortcodeParser.parse(md);

      expect(segments.length, 0);
    });

    test('shortcode without ID does not match regex', () {
      const md = 'Text {{question:}} more';
      final segments = ShortcodeParser.parse(md);

      // {{question:}} does not match regex because \\w+ requires at least 1 char
      // So the entire text is returned as a single TextSegment
      expect(segments.length, 1);
      expect(segments[0], isA<TextSegment>());
      expect(segments[0].whenOrNull(text: (t) => t), 'Text {{question:}} more');
    });
  });
}
