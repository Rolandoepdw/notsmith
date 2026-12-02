import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
    if (!AiService.instance.isConfigured) {
      return _buildNotConfigured(context);
    }

    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final available = media.size.height - media.padding.top - keyboard - 8;
    final sheetHeight = math.max(
      240.0,
      math.min(media.size.height * 0.42, available),
    );

    return BlocConsumer<AiCubit, AiState>(
      listener: (context, state) {
        state.whenOrNull(
          responding: (response) {
            _showResponseActions(context, response);
          },
        );
      },
      builder: (context, state) {
        final isIdle = state.maybeWhen(idle: () => true, orElse: () => false);
        return AnimatedPadding(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(bottom: keyboard),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            alignment: Alignment.bottomCenter,
            child: Container(
              height: isIdle ? null : sheetHeight,
              constraints: BoxConstraints(maxHeight: sheetHeight),
              decoration: const BoxDecoration(
                color: Color(0xFF232323),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                border: Border(
                  top: BorderSide(color: Color(0xFF2E2E2E), width: 1),
                ),
              ),
              child: SafeArea(
                top: false,
                bottom: keyboard == 0,
                child: Column(
                  mainAxisSize: isIdle ? MainAxisSize.min : MainAxisSize.max,
                  children: [
                    // Handle
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E2E2E),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.smart_toy,
                            color: Color(0xFFE8754A),
                            size: 20,
                          ),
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
                    ),
                    // Quick action chips
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _QuickChip(
                            label: 'Generate questions',
                            onTap: () => _sendQuickPrompt(
                              'Generate 3 relevant multiple choice questions based on the note content.',
                            ),
                          ),
                          _QuickChip(
                            label: 'Improve content',
                            onTap: () => _sendQuickPrompt(
                              'Improve the clarity and quality of this note content.',
                            ),
                          ),
                          _QuickChip(
                            label: 'Add diagram',
                            onTap: () => _sendQuickPrompt(
                              'Suggest a Mermaid diagram that would help explain the concepts in this note.',
                            ),
                          ),
                          _QuickChip(
                            label: 'Review quality',
                            onTap: () => _sendQuickPrompt(
                              'Review this note for pedagogical quality and suggest improvements.',
                            ),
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
                          hintText: 'Ask the AI...',
                          hintStyle: const TextStyle(color: Color(0xFF616161)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Color(0xFF2E2E2E),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Color(0xFF2E2E2E),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: Color(0xFFE8754A),
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          suffixIcon: IconButton(
                            icon: const Icon(
                              Icons.send,
                              color: Color(0xFFE8754A),
                            ),
                            onPressed: () {
                              if (_promptController.text.isNotEmpty) {
                                _sendQuickPrompt(_promptController.text);
                              }
                            },
                          ),
                        ),
                        style: const TextStyle(color: Color(0xFFF5F5F5)),
                        maxLines: 1,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (text) {
                          if (text.isNotEmpty) _sendQuickPrompt(text);
                        },
                      ),
                    ),
                    if (isIdle)
                      const SizedBox(height: 16)
                    else
                      Expanded(
                        child: state.when(
                          idle: () => const SizedBox.shrink(),
                          loading: () => const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  color: Color(0xFFE8754A),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Thinking...',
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
                                border: Border.all(
                                  color: const Color(0xFF2E2E2E),
                                ),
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
                                style: const TextStyle(
                                  color: Color(0xFFFFB59B),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotConfigured(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFF232323),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        border: Border(top: BorderSide(color: Color(0xFF2E2E2E), width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.smart_toy_outlined,
            size: 48,
            color: Color(0xFFE8754A),
          ),
          const SizedBox(height: 12),
          const Text(
            'AI is not configured',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFFF5F5F5),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Add an API key and pick a model in Settings to use the assistant.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF9E9E9E)),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF2E2E2E)),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: Color(0xFF9E9E9E)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final router = GoRouter.of(context);
                    Navigator.pop(context);
                    router.go('/settings');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8754A),
                  ),
                  child: const Text(
                    'Open settings',
                    style: TextStyle(color: Color(0xFF0D0D0D)),
                  ),
                ),
              ),
            ],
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
          color: Color(0xFF232323),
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
                  side: const BorderSide(color: Color(0xFFFFB59B)),
                ),
                child: const Text(
                  'Discard',
                  style: TextStyle(color: Color(0xFFFFB59B)),
                ),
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
                  backgroundColor: const Color(0xFFE8754A),
                ),
                child: const Text(
                  'Apply',
                  style: TextStyle(color: Color(0xFF0D0D0D)),
                ),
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
