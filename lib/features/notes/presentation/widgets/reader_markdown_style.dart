import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

/// Markdown theme used by the note reader.
///
/// Kept outside the page so it can be tested independently: the Markdown
/// table builder requires [MarkdownStyleSheet.tableColumnWidth] to be set.
MarkdownStyleSheet readerMarkdownStyleSheet() {
  const text = Color(0xFFF5F5F5);
  const muted = Color(0xFF9E9E9E);
  return MarkdownStyleSheet(
    p: const TextStyle(color: text, fontSize: 16, height: 1.65),
    h1: const TextStyle(
      color: text,
      fontSize: 26,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    h2: const TextStyle(
      color: text,
      fontSize: 21,
      fontWeight: FontWeight.w700,
      height: 1.35,
    ),
    h3: const TextStyle(
      color: text,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    h4: const TextStyle(color: text, fontSize: 16, fontWeight: FontWeight.w600),
    h5: const TextStyle(color: text, fontSize: 15, fontWeight: FontWeight.w600),
    h6: const TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600),
    strong: const TextStyle(color: text, fontWeight: FontWeight.w700),
    em: const TextStyle(color: text, fontStyle: FontStyle.italic),
    a: const TextStyle(
      color: Color(0xFFE8754A),
      decoration: TextDecoration.underline,
    ),
    code: const TextStyle(
      color: Color(0xFFE8754A),
      backgroundColor: Color(0xFF232323),
      fontFamily: 'JetBrainsMono',
      fontSize: 13,
    ),
    // Custom pre builders already draw their own surface; keep this wrapper
    // invisible so diagrams/code blocks don't get a double border.
    codeblockDecoration: const BoxDecoration(),
    codeblockPadding: EdgeInsets.zero,
    blockquote: const TextStyle(
      color: muted,
      fontStyle: FontStyle.italic,
      height: 1.5,
    ),
    blockquoteDecoration: const BoxDecoration(
      color: Color(0xFF151515),
      border: Border(left: BorderSide(color: Color(0xFFE8754A), width: 3)),
    ),
    blockquotePadding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
    listBullet: const TextStyle(
      color: Color(0xFFE8754A),
      fontSize: 16,
      height: 1.65,
    ),
    listBulletPadding: const EdgeInsets.only(right: 8),
    horizontalRuleDecoration: const BoxDecoration(
      border: Border(top: BorderSide(color: Color(0xFF2E2E2E))),
    ),
    tableBorder: TableBorder.all(color: const Color(0xFF2E2E2E)),
    tableColumnWidth: const FlexColumnWidth(),
    tableHead: const TextStyle(color: text, fontWeight: FontWeight.w700),
    tableBody: const TextStyle(color: text),
    tableCellsPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    blockSpacing: 12,
  );
}
