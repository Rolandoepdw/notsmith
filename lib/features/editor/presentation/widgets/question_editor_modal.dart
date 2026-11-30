import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' show QuillController;

class QuestionEditorModal extends StatefulWidget {
  final QuillController controller;
  final String? questionId;

  const QuestionEditorModal({
    super.key,
    required this.controller,
    this.questionId,
  });

  @override
  State<QuestionEditorModal> createState() => _QuestionEditorModalState();
}

class _QuestionEditorModalState extends State<QuestionEditorModal> {
  String _type = 'multiple_choice';
  final _promptController = TextEditingController();
  final _optionsControllers = <TextEditingController>[];
  int _correctIndex = 0;
  final _explanationCorrectController = TextEditingController();
  final _explanationIncorrectController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize with 4 empty options for multiple choice
    for (int i = 0; i < 4; i++) {
      _optionsControllers.add(TextEditingController());
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    for (final c in _optionsControllers) {
      c.dispose();
    }
    _explanationCorrectController.dispose();
    _explanationIncorrectController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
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
                // Handle
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Color(0xFF252525),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Title
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.questionId != null ? 'Edit Question' : 'New Question',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                // Form
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Type dropdown
                      DropdownButtonFormField<String>(
                        key: ValueKey(_type),
                        initialValue: _type,
                        decoration: const InputDecoration(
                          labelText: 'Type',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'multiple_choice', child: Text('Multiple Choice')),
                          DropdownMenuItem(value: 'true_false', child: Text('True / False')),
                        ],
                        onChanged: (v) => setState(() => _type = v!),
                      ),
                      const SizedBox(height: 16),
                      // Prompt
                      TextField(
                        controller: _promptController,
                        decoration: const InputDecoration(
                          labelText: 'Question Prompt',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 16),
                      // Options (for multiple choice)
                      if (_type == 'multiple_choice') ...[
                        const Text('Options:', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        RadioGroup<int>(
                          groupValue: _correctIndex,
                          onChanged: (v) {
                            if (v != null) setState(() => _correctIndex = v);
                          },
                          child: Column(
                            children: [
                              for (int i = 0; i < _optionsControllers.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Radio<int>(
                                        value: i,
                                        activeColor: const Color(0xFFE8754A),
                                      ),
                                      Expanded(
                                        child: TextField(
                                          controller: _optionsControllers[i],
                                          decoration: InputDecoration(
                                            labelText: 'Option ${i + 1}',
                                            border: const OutlineInputBorder(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            setState(() {
                              _optionsControllers.add(TextEditingController());
                            });
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Option'),
                        ),
                        const SizedBox(height: 16),
                      ],
                      // True/False toggle
                      if (_type == 'true_false') ...[
                        const Text('Correct Answer:', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ChoiceChip(
                                label: const Text('True'),
                                selected: _correctIndex == 0,
                                selectedColor: const Color(0xFFE8754A),
                                onSelected: (_) => setState(() => _correctIndex = 0),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ChoiceChip(
                                label: const Text('False'),
                                selected: _correctIndex == 1,
                                selectedColor: const Color(0xFFFFB59B),
                                onSelected: (_) => setState(() => _correctIndex = 1),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                      // Explanations
                      TextField(
                        controller: _explanationCorrectController,
                        decoration: const InputDecoration(
                          labelText: 'Explanation (Correct)',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _explanationIncorrectController,
                        decoration: const InputDecoration(
                          labelText: 'Explanation (Incorrect)',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 24),
                      // Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _saveQuestion,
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

  void _saveQuestion() {
    // TODO: Save question to DB and insert shortcode into editor
    Navigator.pop(context);
  }
}
