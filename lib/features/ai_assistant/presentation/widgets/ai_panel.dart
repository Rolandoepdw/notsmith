import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart';

class AiPanel extends StatefulWidget {
  final String currentContent;
  final Function(String newContent) onApplyChanges;

  const AiPanel({
    super.key,
    required this.currentContent,
    required this.onApplyChanges,
  });

  @override
  State<AiPanel> createState() => _AiPanelState();
}

class _AiPanelState extends State<AiPanel> {
  final _promptController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _promptController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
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
              color: const Color(0xFF252525),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.smart_toy, color: Color(0xFFE8754A), size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Notsmith AI',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF5F5F5),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Color(0xFF9E9E9E)),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          // Quick action chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickChip(
                  label: 'Generar preguntas',
                  onTap: () => _sendQuickPrompt('Generate 3 relevant multiple choice questions based on the lesson content.'),
                ),
                _QuickChip(
                  label: 'Mejorar contenido',
                  onTap: () => _sendQuickPrompt('Improve the clarity and quality of this lesson content.'),
                ),
                _QuickChip(
                  label: 'Añadir diagrama',
                  onTap: () => _sendQuickPrompt('Suggest a Mermaid diagram that would help explain the concepts in this lesson.'),
                ),
                _QuickChip(
                  label: 'Revisar calidad',
                  onTap: () => _sendQuickPrompt('Review this lesson for pedagogical quality and suggest improvements.'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _promptController,
              decoration: InputDecoration(
                hintText: 'Pregúntale a la IA...',
                hintStyle: const TextStyle(color: Color(0xFF616161)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFF252525)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFF252525)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFFE8754A)),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFFE8754A)),
                  onPressed: () {
                    if (_promptController.text.isNotEmpty) {
                      _sendQuickPrompt(_promptController.text);
                    }
                  },
                ),
              ),
              style: const TextStyle(color: Color(0xFFF5F5F5)),
              maxLines: 2,
              textInputAction: TextInputAction.send,
              onSubmitted: (text) {
                if (text.isNotEmpty) _sendQuickPrompt(text);
              },
            ),
          ),
          const SizedBox(height: 16),
          // Response area
          Expanded(
            child: BlocConsumer<AiCubit, AiState>(
              listener: (context, state) {
                state.whenOrNull(
                  responding: (response) {
                    _showResponseActions(context, response);
                  },
                );
              },
              builder: (context, state) {
                return state.when(
                  idle: () => const Center(
                    child: Text(
                      'Escribe un prompt o usa las acciones rápidas',
                      style: TextStyle(color: Color(0xFF616161)),
                    ),
                  ),
                  loading: () => const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Color(0xFFE8754A)),
                        SizedBox(height: 16),
                        Text(
                          'Pensando...',
                          style: TextStyle(color: Color(0xFF9E9E9E)),
                        ),
                      ],
                    ),
                  ),
                  responding: (response) => SingleChildScrollView(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D0D0D),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF252525)),
                      ),
                      child: Text(
                        response.content,
                        style: const TextStyle(
                          color: Color(0xFFF5F5F5),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                  error: (error) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Error: $error',
                        style: const TextStyle(color: Color(0xFFFFB4AB)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _sendQuickPrompt(String prompt) {
    _promptController.text = prompt;
    context.read<AiCubit>().sendPrompt(prompt, widget.currentContent);
  }

  void _showResponseActions(BuildContext context, AiResponse response) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1A),
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.read<AiCubit>().discardChanges();
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFFFB4AB)),
                ),
                child: const Text('Descartar', style: TextStyle(color: Color(0xFFFFB4AB))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  widget.onApplyChanges(response.content);
                  context.read<AiCubit>().applyChanges();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF41E185),
                ),
                child: const Text('Aplicar', style: TextStyle(color: Color(0xFF0D0D0D))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      backgroundColor: const Color(0xFFE8754A).withValues(alpha: 0.1),
      side: const BorderSide(color: Color(0xFFE8754A)),
      labelStyle: const TextStyle(color: Color(0xFFE8754A), fontSize: 12),
    );
  }
}
