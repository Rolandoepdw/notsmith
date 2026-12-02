/// Keeps assistant responses focused on the artifact the user asked for.
abstract final class AiResponseFormatter {
  static final RegExp _mermaidBlock = RegExp(
    r'```\s*mermaid\s*([\s\S]*?)```',
    caseSensitive: false,
  );

  static bool isDiagramRequest(String prompt) {
    final normalized = prompt.toLowerCase();
    return normalized.contains('diagram') ||
        normalized.contains('diagrama') ||
        normalized.contains('mermaid');
  }

  /// For diagram requests, strip intros, explanations, alternatives and
  /// summaries, leaving only the first Mermaid block.
  static String finalize(String prompt, String content) {
    if (!isDiagramRequest(prompt)) return content;

    final match = _mermaidBlock.firstMatch(content);
    if (match == null) return content;

    final body = match.group(1)?.trim() ?? '';
    if (body.isEmpty) return content;

    return '```mermaid\n$body\n```';
  }
}
