import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:notsmith/features/lessons/domain/entities/content_segment.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';
import 'package:notsmith/features/lessons/domain/services/shortcode_parser.dart';
import 'package:notsmith/features/lessons/presentation/cubit/lesson_reader_cubit.dart';
import 'package:notsmith/features/lessons/presentation/widgets/question_widget.dart';
import 'package:notsmith/features/lessons/presentation/widgets/mermaid_widget.dart';
import 'package:notsmith/features/lessons/presentation/widgets/audio_player_widget.dart';
import 'package:notsmith/features/lessons/presentation/widgets/image_viewer_widget.dart';

class LessonReaderPage extends StatefulWidget {
  final String lessonId;

  const LessonReaderPage({super.key, required this.lessonId});

  @override
  State<LessonReaderPage> createState() => _LessonReaderPageState();
}

class _LessonReaderPageState extends State<LessonReaderPage> {
  LessonReaderCubit? _cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_cubit == null) {
      _cubit = context.read<LessonReaderCubit>();
      _cubit!.loadLesson(widget.lessonId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LessonReaderCubit, LessonReaderState>(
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
              state.lesson?.title ?? 'Loading...',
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

  Widget _buildBody(LessonReaderState state) {
    if (state.status == ReaderStatus.loading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A)));
    }
    if (state.status == ReaderStatus.error) {
      return Center(child: Text('Error: ${state.error}', style: const TextStyle(color: Color(0xFFFFB4AB))));
    }
    if (state.lesson == null) {
      return const Center(child: Text('Lesson not found'));
    }

    final segments = ShortcodeParser.parse(state.lesson!.contentMd);

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(state.lesson!.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
              const SizedBox(height: 24),
              ...segments.map((segment) => segment.when(
                text: (markdown) => MarkdownWidget(data: markdown, shrinkWrap: true, physics: const NeverScrollableScrollPhysics()),
                question: (questionId) {
                  final question = state.lesson!.questions.firstWhere(
                    (q) => q.when(
                      multipleChoice: (id, _, __, ___, ____, _____) => id == questionId,
                      trueFalse: (id, _, __, ___, ____) => id == questionId,
                    ),
                    orElse: () => const Question.multipleChoice(id: '', prompt: 'Question not found', options: [], correctOptionIndex: 0),
                  );
                  return QuestionWidget(question: question, onAnswered: (id, answer) => _cubit?.answerQuestion(id, answer));
                },
                mermaid: (chartId) => MermaidWidget(chartId: chartId, definition: state.lesson!.mermaidCharts[chartId] ?? ''),
                image: (assetId) {
                  final asset = state.lesson!.assets[assetId];
                  if (asset == null) return const SizedBox.shrink();
                  return ImageViewerWidget(assetId: assetId, src: asset.src, alt: asset.alt, caption: asset.caption);
                },
                audio: (assetId) {
                  final asset = state.lesson!.assets[assetId];
                  if (asset == null) return const SizedBox.shrink();
                  return AudioPlayerWidget(assetId: assetId, src: asset.src);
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

  Widget _buildProgressBar(LessonReaderState state) {
    if (state.lesson == null) return const SizedBox.shrink();
    final progress = state.totalQuestions > 0 ? state.answers.length / state.totalQuestions : 0.0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: Color(0xFF1A1A1A), border: Border(top: BorderSide(color: Color(0xFF252525), width: 1))),
      child: Row(
        children: [
          Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(2), child: LinearProgressIndicator(value: progress, backgroundColor: const Color(0xFF252525), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE8754A)), minHeight: 4))),
          const SizedBox(width: 12),
          Text('${state.answers.length} de ${state.totalQuestions} preguntas', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
        ],
      ),
    );
  }

  Widget _buildCompletionOverlay(LessonReaderState state) {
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
              const Text('🎉', style: TextStyle(fontSize: 64)),
              const SizedBox(height: 16),
              const Text('¡Lección Completada!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
              const SizedBox(height: 8),
              Text('${state.answers.length}/${state.totalQuestions} correctas', style: const TextStyle(fontSize: 18, color: Color(0xFFE8754A))),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/'),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE8754A), foregroundColor: const Color(0xFF0D0D0D), minimumSize: const Size(200, 48)),
                child: const Text('Volver al inicio', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
