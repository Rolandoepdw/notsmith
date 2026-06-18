import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show QuillController, QuillSimpleToolbar, QuillSimpleToolbarConfig, QuillToolbarCustomButtonOptions, QuillSimpleToolbarButtonOptions;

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
      child: QuillSimpleToolbar(
        controller: controller,
        config: QuillSimpleToolbarConfig(
          buttonOptions: QuillSimpleToolbarButtonOptions(
            customButtons: QuillToolbarCustomButtonOptions(
              icon: Icon(Icons.help_center),
              tooltip: 'Insert Question',
              onPressed: onInsertQuestion,
            ),
          ),
        ),
      ),
    );
  }
}
