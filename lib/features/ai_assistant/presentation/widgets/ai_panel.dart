import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:notsmith/core/utils/markdown_utils.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart';
import 'package:notsmith/features/notes/presentation/widgets/markdown_mermaid_builder.dart';
import 'package:notsmith/features/notes/presentation/widgets/reader_markdown_style.dart';
import 'package:notsmith/shared/widgets/notsmith_logo.dart';

enum AiApplyMode { append, replace, insertAtCursor }

class AiPanel extends StatefulWidget {
  final String currentContent;
  final void Function(String newContent, AiApplyMode mode) onApplyChanges;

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
  String? _lastPrompt;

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
    // Responses need room: expand almost to the top while keeping the idle
    // sheet compact.
    final expandedHeight = math.max(
      320.0,
      math.min(media.size.height * 0.92, available),
    );

    return BlocBuilder<AiCubit, AiState>(
      builder: (context, state) {
        final isIdle = state.maybeWhen(idle: () => true, orElse: () => false);
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        final response = state.maybeWhen(
          responding: (response) => response,
          orElse: () => null,
        );

        return AnimatedPadding(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(bottom: keyboard),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            alignment: Alignment.bottomCenter,
            child: Container(
              height: isIdle ? null : expandedHeight,
              constraints: BoxConstraints(maxHeight: expandedHeight),
              decoration: const BoxDecoration(
                color: Color(0xFF232323),
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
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
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E2E2E),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    _buildHeader(state),
                    if (isIdle) _buildQuickActions(),
                    _buildInput(isLoading),
                    _buildSendButton(isLoading),
                    if (isIdle)
                      const SizedBox(height: 16)
                    else
                      Expanded(child: _buildContent(state)),
                    if (response != null) _buildApplyBar(response),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(AiState state) {
    final provider = AiService.instance.provider.name;
    final model = AiService.instance.model;
    final status = state.maybeWhen(
      loading: () => 'Forging a response...',
      responding: (_) => 'Suggestion ready',
      error: (_) => 'Could not complete the request',
      orElse: () => model.isEmpty ? 'Ready' : '$provider · $model',
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
      child: Row(
        children: [
          const NotsmithLogo(size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notsmith AI',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                Text(
                  status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _QuickChip(
            icon: Icons.quiz_outlined,
            label: 'Questions',
            onTap: () => _sendQuickPrompt(
              'Generate 3 relevant multiple choice questions based on the note content.',
            ),
          ),
          const SizedBox(width: 8),
          _QuickChip(
            icon: Icons.auto_fix_high,
            label: 'Improve',
            onTap: () => _sendQuickPrompt(
              'Improve the clarity and quality of this note content.',
            ),
          ),
          const SizedBox(width: 8),
          _QuickChip(
            icon: Icons.account_tree_outlined,
            label: 'Diagram',
            onTap: () => _sendQuickPrompt(
              'Create a Mermaid diagram for the main concepts in this note. '
              'Return ONLY one fenced ```mermaid code block. No introduction, '
              'no explanation, no alternatives and no summary.',
            ),
          ),
          const SizedBox(width: 8),
          _QuickChip(
            icon: Icons.fact_check_outlined,
            label: 'Review',
            onTap: () => _sendQuickPrompt(
              'Review this note for pedagogical quality and suggest improvements.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(bool isLoading) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: TextField(
        controller: _promptController,
        enabled: !isLoading,
        decoration: InputDecoration(
          hintText: isLoading ? 'Working on it...' : 'Ask about this note...',
          hintStyle: const TextStyle(color: Color(0xFF616161)),
          filled: true,
          fillColor: const Color(0xFF1A1A1A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF2E2E2E)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF2E2E2E)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE8754A)),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: const TextStyle(color: Color(0xFFF5F5F5)),
        maxLines: 1,
        textInputAction: TextInputAction.send,
        onSubmitted: (text) {
          if (text.trim().isNotEmpty) _sendQuickPrompt(text);
        },
      ),
    );
  }

  Widget _buildSendButton(bool isLoading) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _promptController,
      builder: (context, value, _) {
        final canSend = !isLoading && value.text.trim().isNotEmpty;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: canSend
                  ? () => _sendQuickPrompt(_promptController.text)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8754A),
                foregroundColor: const Color(0xFF0D0D0D),
                disabledBackgroundColor: const Color(0xFF2E2E2E),
                disabledForegroundColor: const Color(0xFF616161),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.send, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Send',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(AiState state) {
    return state.when(
      idle: () => const SizedBox.shrink(),
      loading: () => _buildThinking(),
      responding: (response) => _buildResponse(response),
      error: (error) => _buildError(error),
    );
  }

  Widget _buildThinking() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFFE8754A),
                ),
              ),
              SizedBox(width: 10),
              Text(
                'Forging your content...',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF5F5F5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _SkeletonLine(widthFactor: 1),
          const SizedBox(height: 8),
          const _SkeletonLine(widthFactor: 0.88),
          const SizedBox(height: 8),
          const _SkeletonLine(widthFactor: 0.64),
          const SizedBox(height: 12),
          const Text(
            'Reading the note and preparing a draft.',
            style: TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)),
          ),
        ],
      ),
    );
  }

  Widget _buildResponse(AiResponse response) {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, size: 14, color: Color(0xFFE8754A)),
              SizedBox(width: 6),
              Text(
                'SUGGESTION',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: Color(0xFFE8754A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2E2E2E)),
            ),
            child: MarkdownBody(
              data: MarkdownUtils.prepare(response.content),
              extensionSet: md.ExtensionSet.gitHubFlavored,
              styleSheet: readerMarkdownStyleSheet(),
              builders: {'pre': MarkdownMermaidBuilder()},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplyBar(AiResponse response) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      decoration: const BoxDecoration(
        color: Color(0xFF232323),
        border: Border(top: BorderSide(color: Color(0xFF2E2E2E))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Apply this suggestion',
            style: TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ApplyButton(
                  icon: Icons.playlist_add,
                  label: 'Append',
                  onTap: () => _apply(response, AiApplyMode.append),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ApplyButton(
                  icon: Icons.swap_horiz,
                  label: 'Replace',
                  onTap: () => _apply(response, AiApplyMode.replace),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ApplyButton(
                  icon: Icons.input,
                  label: 'Insert',
                  onTap: () => _apply(response, AiApplyMode.insertAtCursor),
                ),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: _discard,
            icon: const Icon(Icons.close, size: 16),
            label: const Text('Discard'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF9E9E9E),
              textStyle: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 32, color: Color(0xFFFFB59B)),
            const SizedBox(height: 8),
            const Text(
              'The assistant could not respond',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFFF5F5F5),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              error,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)),
            ),
            if (_lastPrompt != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _sendQuickPrompt(_lastPrompt!),
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Try again'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE8754A),
                  side: const BorderSide(color: Color(0xFFE8754A)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNotConfigured(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        decoration: const BoxDecoration(
          color: Color(0xFF232323),
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
          border: Border(top: BorderSide(color: Color(0xFF2E2E2E), width: 1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const NotsmithLogo(size: 56),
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
              'Add an API key and pick a model in Settings to start forging with AI.',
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
      ),
    );
  }

  void _sendQuickPrompt(String prompt) {
    final trimmed = prompt.trim();
    if (trimmed.isEmpty) return;
    _lastPrompt = trimmed;
    _promptController.clear();
    FocusScope.of(context).unfocus();
    context.read<AiCubit>().sendPrompt(trimmed, widget.currentContent);
  }

  void _discard() {
    context.read<AiCubit>().discardChanges();
    Navigator.pop(context);
  }

  void _apply(AiResponse response, AiApplyMode mode) {
    widget.onApplyChanges(response.content, mode);
    context.read<AiCubit>().applyChanges();
    Navigator.pop(context);
  }
}

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _QuickChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 16, color: const Color(0xFFE8754A)),
      label: Text(label),
      onPressed: onTap,
      backgroundColor: const Color(0xFF2E2E2E),
      side: const BorderSide(color: Color(0xFF3A3A3A)),
      labelStyle: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}

class _ApplyButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ApplyButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFFF5F5F5),
        side: const BorderSide(color: Color(0xFF3A3A3A)),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  final double widthFactor;

  const _SkeletonLine({required this.widthFactor});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      alignment: Alignment.centerLeft,
      widthFactor: widthFactor,
      child: Container(
        height: 10,
        decoration: BoxDecoration(
          color: const Color(0xFF2E2E2E),
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}
