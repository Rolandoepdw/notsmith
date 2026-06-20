import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, QuillSimpleToolbar, QuillSimpleToolbarConfig;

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
        color: Color(0xFF1A1A1A),
        border: Border(bottom: BorderSide(color: Color(0xFF252525), width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Main formatting toolbar
          QuillSimpleToolbar(
            controller: controller,
            config: const QuillSimpleToolbarConfig(
              multiRowsDisplay: false,
              showBoldButton: true,
              showItalicButton: true,
              showUnderLineButton: true,
              showStrikeThrough: true,
              showInlineCode: true,
              showColorButton: false,
              showBackgroundColorButton: false,
              showClearFormat: false,
              showAlignmentButtons: false,
              showLeftAlignment: false,
              showCenterAlignment: false,
              showRightAlignment: false,
              showJustifyAlignment: false,
              showHeaderStyle: true,
              showListNumbers: true,
              showListBullets: true,
              showListCheck: false,
              showCodeBlock: true,
              showIndent: false,
              showLink: true,
              showUndo: true,
              showRedo: true,
            ),
          ),
          // Custom action bar
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                _ToolbarButton(
                  icon: Icons.help_center,
                  tooltip: 'Pregunta',
                  onPressed: onInsertQuestion,
                ),
                _ToolbarButton(
                  icon: Icons.schema,
                  tooltip: 'Diagrama Mermaid',
                  onPressed: onInsertMermaid,
                ),
                _ToolbarButton(
                  icon: Icons.image,
                  tooltip: 'Insertar imagen',
                  onPressed: onInsertImage,
                ),
                _ToolbarButton(
                  icon: Icons.mic,
                  tooltip: 'Grabar audio',
                  onPressed: onInsertAudio,
                ),
                const Spacer(),
                _ToolbarButton(
                  icon: Icons.smart_toy,
                  tooltip: 'Asistente IA',
                  onPressed: onOpenAi,
                  highlight: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool highlight;

  const _ToolbarButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: highlight ? const Color(0xFFE8754A).withValues(alpha: 0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            icon,
            size: 18,
            color: highlight ? const Color(0xFFE8754A) : const Color(0xFF9E9E9E),
          ),
        ),
      ),
    );
  }
}
