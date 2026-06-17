import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, QuillToolbarToggleStyleButton, Attribute;

class EditorToolbar extends StatelessWidget {
  final QuillController controller;
  final VoidCallback onInsertQuestion;
  final VoidCallback onInsertMermaid;
  final VoidCallback onInsertImage;
  final VoidCallback onInsertAudio;
  final VoidCallback onOpenAi;

  const EditorToolbar({
    super.key,
    required this.controller,
    required this.onInsertQuestion,
    required this.onInsertMermaid,
    required this.onInsertImage,
    required this.onInsertAudio,
    required this.onOpenAi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF252525), width: 1)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.bold,
            ),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.italic,
            ),
            const SizedBox(width: 4),
            const VerticalDivider(width: 1, color: Color(0xFF252525)),
            const SizedBox(width: 4),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.h1,
            ),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.h2,
            ),
            const SizedBox(width: 4),
            const VerticalDivider(width: 1, color: Color(0xFF252525)),
            const SizedBox(width: 4),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.ul,
            ),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.ol,
            ),
            QuillToolbarToggleStyleButton(
              controller: controller,
              attribute: Attribute.blockQuote,
            ),
            const SizedBox(width: 4),
            const VerticalDivider(width: 1, color: Color(0xFF252525)),
            const SizedBox(width: 4),
            _ToolbarButton(
              icon: Icons.help_center,
              tooltip: 'Insert Question',
              onPressed: onInsertQuestion,
            ),
            _ToolbarButton(
              icon: Icons.bar_chart,
              tooltip: 'Insert Diagram',
              onPressed: onInsertMermaid,
            ),
            _ToolbarButton(
              icon: Icons.image,
              tooltip: 'Insert Image',
              onPressed: onInsertImage,
            ),
            _ToolbarButton(
              icon: Icons.volume_up,
              tooltip: 'Insert Audio',
              onPressed: onInsertAudio,
            ),
            const SizedBox(width: 4),
            const VerticalDivider(width: 1, color: Color(0xFF252525)),
            const SizedBox(width: 4),
            _ToolbarButton(
              icon: Icons.smart_toy,
              tooltip: 'Forge AI',
              onPressed: onOpenAi,
              color: const Color(0xFFE8754A),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color? color;

  const _ToolbarButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: 20),
      color: color ?? const Color(0xFF9E9E9E),
      tooltip: tooltip,
      onPressed: onPressed,
      splashRadius: 20,
    );
  }
}
