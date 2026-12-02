import 'package:flutter_quill/quill_delta.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:markdown_quill/markdown_quill.dart';

/// Servicio de conversión Markdown ↔ Delta
class MarkdownConverter {
  static final MarkdownConverter instance = MarkdownConverter._();
  MarkdownConverter._();

  late final md.Document _mdDocument;
  late final MarkdownToDelta _mdToDelta;
  late final DeltaToMarkdown _deltaToMd;

  void init() {
    _mdDocument = md.Document(encodeHtml: false);
    _mdToDelta = MarkdownToDelta(markdownDocument: _mdDocument);
    // Relaxed escaping keeps Markdown typed by the user intact: plain text
    // such as "# Heading" or "**bold**" is not escaped.
    _deltaToMd = DeltaToMarkdown(
      customContentHandler: DeltaToMarkdown.escapeSpecialCharactersRelaxed,
    );
  }

  /// Convierte Markdown string a Delta
  Delta markdownToDelta(String markdown) {
    return _mdToDelta.convert(markdown);
  }

  /// Convierte Delta a Markdown string
  String deltaToMarkdown(Delta delta) {
    return _deltaToMd.convert(delta);
  }
}
