import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show EmbedBuilder, EmbedContext;

/// Renders the `divider` embed produced when Markdown contains a horizontal
/// rule (`---`). flutter_quill does not ship a builder for it by default.
class DividerEmbedBuilder extends EmbedBuilder {
  const DividerEmbedBuilder();

  @override
  String get key => 'divider';

  @override
  Widget build(BuildContext context, EmbedContext embedContext) {
    return const Divider(height: 24, thickness: 1, color: Color(0xFF2E2E2E));
  }
}

/// Prevents a crash if the Markdown converter introduces another embed type.
class UnknownEmbedBuilder extends EmbedBuilder {
  const UnknownEmbedBuilder();

  @override
  String get key => 'unknown';

  @override
  Widget build(BuildContext context, EmbedContext embedContext) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF232323),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: Text(
        'Unsupported embed: ${embedContext.node.value.type}',
        style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)),
      ),
    );
  }
}
