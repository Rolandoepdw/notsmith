import 'package:notsmith/features/notes/domain/entities/content_segment.dart';

class ShortcodeParser {
  static final RegExp _regex = RegExp(
    r'\{\{(question|mermaid|image|audio):([^}]+)\}\}',
  );

  static List<ContentSegment> parse(String contentMd) {
    final segments = <ContentSegment>[];
    var lastEnd = 0;

    for (final match in _regex.allMatches(contentMd)) {
      // Add text before the shortcode
      if (match.start > lastEnd) {
        final text = contentMd.substring(lastEnd, match.start);
        if (text.isNotEmpty) {
          segments.add(ContentSegment.text(markdown: text));
        }
      }

      // Add the shortcode segment
      final type = match.group(1)!;
      final id = match.group(2)!;

      switch (type) {
        case 'question':
          segments.add(ContentSegment.question(questionId: id));
          break;
        case 'mermaid':
          segments.add(ContentSegment.mermaid(chartId: id));
          break;
        case 'image':
          segments.add(ContentSegment.image(assetId: id));
          break;
        case 'audio':
          segments.add(ContentSegment.audio(assetId: id));
          break;
      }

      lastEnd = match.end;
    }

    // Add remaining text
    if (lastEnd < contentMd.length) {
      final text = contentMd.substring(lastEnd);
      if (text.isNotEmpty) {
        segments.add(ContentSegment.text(markdown: text));
      }
    }

    return segments;
  }
}
