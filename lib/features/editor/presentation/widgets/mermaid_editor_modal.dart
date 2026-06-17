import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' show QuillController;

class MermaidEditorModal extends StatefulWidget {
  final QuillController controller;
  final String? chartId;

  const MermaidEditorModal({
    super.key,
    required this.controller,
    this.chartId,
  });

  @override
  State<MermaidEditorModal> createState() => _MermaidEditorModalState();
}

class _MermaidEditorModalState extends State<MermaidEditorModal> {
  final _codeController = TextEditingController();
  String _previewError = '';

  @override
  void initState() {
    super.initState();
    _codeController.text = '''graph TD
  A[Start] --> B{Decision}
  B -->|Yes| C[End]
  B -->|No| A''';
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(top: BorderSide(color: Color(0xFF252525), width: 1)),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF252525),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.chartId != null ? 'Edit Diagram' : 'New Diagram',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Code editor
                      TextField(
                        controller: _codeController,
                        decoration: const InputDecoration(
                          labelText: 'Mermaid Code',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 8,
                        style: const TextStyle(
                          fontFamily: 'JetBrainsMono',
                          fontSize: 14,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      // Preview
                      const Text('Preview:', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D0D0D),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF252525)),
                        ),
                        child: Center(
                          child: Text(
                            _codeController.text.isEmpty
                                ? 'Enter Mermaid code to see preview'
                                : 'Diagram Preview\n(WebView rendering in v2)',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Color(0xFF9E9E9E)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _saveChart,
                            child: const Text('Save'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _saveChart() {
    // TODO: Save chart to DB and insert shortcode
    Navigator.pop(context);
  }
}
