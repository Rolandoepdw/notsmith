import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:notsmith/features/notes/domain/entities/content_segment.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
import 'package:notsmith/features/notes/domain/services/shortcode_parser.dart';
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart';
import 'package:notsmith/features/notes/presentation/widgets/question_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/mermaid_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/audio_player_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/image_viewer_widget.dart';

class NoteReaderPage extends StatefulWidget {
  final String noteId;

  const NoteReaderPage({super.key, required this.noteId});

  @override
  State<NoteReaderPage> createState() => _NoteReaderPageState();
}

class _NoteReaderPageState extends State<NoteReaderPage> {
  NoteReaderCubit? _cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_cubit == null) {
      _cubit = context.read<NoteReaderCubit>();
      _cubit!.loadNote(widget.noteId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteReaderCubit, NoteReaderState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFF0D0D0D),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1A1A1A),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                } else {
                  context.go('/');
                }
              },
            ),
            title: Text(
              state.note?.title ?? 'Loading...',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.more_vert, color: Color(0xFF9E9E9E)),
                onPressed: () {},
              ),
            ],
          ),
          body: _buildBody(state),
          bottomNavigationBar: _buildProgressBar(state),
        );
      },
    );
  }

  Widget _buildBody(NoteReaderState state) {
    if (state.status == ReaderStatus.loading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A)));
    }
    if (state.status == ReaderStatus.error) {
      return Center(child: Text('Error: ${state.error}', style: const TextStyle(color: Color(0xFFFFB59B))));
    }
    if (state.note == null) {
      return const Center(child: Text('Note not found'));
    }

    final segments = ShortcodeParser.parse(state.note!.contentMd);
    print('[Reader] segments: ${segments.length}');
    for (final s in segments) {
      s.when(
        text: (md) => print('[Reader] text segment: ${md.substring(0, md.length.clamp(0, 50))}'),
        question: (id) => print('[Reader] question segment: $id'),
        mermaid: (id) => print('[Reader] mermaid segment: $id'),
        image: (id) => print('[Reader] image segment: $id'),
        audio: (id) => print('[Reader] audio segment: $id'),
      );
    }

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(state.note!.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
              const SizedBox(height: 24),
              ...segments.map((segment) => segment.when(
                text: (markdown) => MarkdownBody(
                  data: markdown,
                  styleSheet: MarkdownStyleSheet(
                    p: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 16, height: 1.6),
                    h1: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 24, fontWeight: FontWeight.w700),
                    h2: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 20, fontWeight: FontWeight.w600),
                    h3: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 18, fontWeight: FontWeight.w600),
                    code: const TextStyle(color: Color(0xFFE8754A), backgroundColor: Color(0xFF252525), fontFamily: 'JetBrainsMono'),
                    blockquote: const TextStyle(color: Color(0xFF9E9E9E), fontStyle: FontStyle.italic),
                    a: const TextStyle(color: Color(0xFFE8754A)),
                  ),
                ),
                question: (questionId) {
                  final question = state.note!.questions.firstWhere(
                    (q) => q.when(
                      multipleChoice: (id, _, _, _, _, _) => id == questionId,
                      trueFalse: (id, _, _, _, _) => id == questionId,
                    ),
                    orElse: () => const Question.multipleChoice(id: '', prompt: 'Question not found', options: [], correctOptionIndex: 0),
                  );
                  return QuestionWidget(question: question, onAnswered: (id, answer) => _cubit?.answerQuestion(id, answer));
                },
                mermaid: (chartId) => MermaidWidget(chartId: chartId, definition: state.note!.mermaidCharts[chartId] ?? ''),
                image: (assetId) {
                  final asset = state.note!.assets[assetId];
                  if (asset == null) return const SizedBox.shrink();
                  print('[Reader] rendering image: assetId=$assetId, noteId=${state.note!.id}');
                  return ImageViewerWidget(
                    assetId: assetId,
                    src: asset.src,
                    alt: asset.alt,
                    caption: asset.caption,
                    noteId: state.note!.id,
                  );
                },
                audio: (assetId) {
                  final asset = state.note!.assets[assetId];
                  if (asset == null) return const SizedBox.shrink();
                  return AudioPlayerWidget(
                    assetId: assetId,
                    src: asset.src,
                    noteId: state.note!.id,
                  );
                },
              )),
              const SizedBox(height: 80),
            ],
          ),
        ),
        if (state.isCompleted) _buildCompletionOverlay(state),
      ],
    );
  }

  Widget _buildProgressBar(NoteReaderState state) {
    if (state.note == null) return const SizedBox.shrink();
    final progress = state.totalQuestions > 0 ? state.answers.length / state.totalQuestions : 0.0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: Color(0xFF1A1A1A), border: Border(top: BorderSide(color: Color(0xFF252525), width: 1))),
      child: Row(
        children: [
          Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(2), child: LinearProgressIndicator(value: progress, backgroundColor: const Color(0xFF252525), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE8754A)), minHeight: 4))),
          const SizedBox(width: 12),
          Text('${state.answers.length} of ${state.totalQuestions} questions', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
        ],
      ),
    );
  }

  Widget _buildCompletionOverlay(NoteReaderState state) {
    return Container(
      color: const Color(0xFF0D0D0D).withAlpha(230),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(32),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF252525))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, size: 64, color: Color(0xFFE8754A)),
              const SizedBox(height: 16),
              const Text('Lesson complete!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
              const SizedBox(height: 8),
              Text('${state.answers.length}/${state.totalQuestions} correct', style: const TextStyle(fontSize: 18, color: Color(0xFFE8754A))),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/'),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE8754A), foregroundColor: const Color(0xFF0D0D0D), minimumSize: const Size(200, 48)),
                child: const Text('Back to home', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
