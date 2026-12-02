import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:notsmith/features/notes/presentation/widgets/mermaid_widget.dart';

/// Renders fenced ```mermaid blocks as diagrams instead of raw code, and
/// keeps other fenced blocks in a themed code surface.
class MarkdownMermaidBuilder extends MarkdownElementBuilder {
  MarkdownMermaidBuilder();

  @override
  bool isBlockElement() => true;

  @override
  Widget? visitElementAfterWithContext(
    BuildContext context,
    md.Element element,
    TextStyle? preferredStyle,
    TextStyle? parentStyle,
  ) {
    md.Element? codeElement;
    for (final child in element.children ?? const <md.Node>[]) {
      if (child is md.Element) {
        codeElement = child;
        break;
      }
    }

    final className = codeElement?.attributes['class'] ?? '';
    final source = (codeElement?.textContent ?? element.textContent).trim();

    if (className.contains('language-mermaid') && source.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: MermaidWidget(
          chartId: 'md-${source.hashCode}',
          definition: source,
        ),
      );
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(
          source,
          style: const TextStyle(
            color: Color(0xFFE8754A),
            fontFamily: 'JetBrainsMono',
            fontSize: 13,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}
