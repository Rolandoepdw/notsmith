import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:notsmith/core/utils/markdown_utils.dart';
import 'package:notsmith/features/notes/domain/entities/content_segment.dart';
import 'package:notsmith/features/notes/domain/entities/question.dart';
import 'package:notsmith/features/notes/domain/services/shortcode_parser.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/library_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/note_reader_cubit.dart';
import 'package:notsmith/features/notes/presentation/widgets/question_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/mermaid_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/audio_player_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/image_viewer_widget.dart';
import 'package:notsmith/features/notes/presentation/widgets/markdown_mermaid_builder.dart';
import 'package:notsmith/features/notes/presentation/widgets/reader_markdown_style.dart';

class NoteReaderPage extends StatefulWidget {
  final String noteId;

  const NoteReaderPage({super.key, required this.noteId});

  @override
  State<NoteReaderPage> createState() => _NoteReaderPageState();
}

class _NoteReaderPageState extends State<NoteReaderPage> {
  NoteReaderCubit? _cubit;
  final ScrollController _scrollController = ScrollController();
  double _readingProgress = 0;
  int _lastSavedReadingProgress = -1;
  int _lastSavedPosition = -1;
  bool _restoredScroll = false;
  bool _isLeaving = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateReadingProgress);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateReadingProgress);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateReadingProgress() {
    if (!mounted || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    final value = position.maxScrollExtent <= 0
        ? 1.0
        : (position.pixels / position.maxScrollExtent).clamp(0.0, 1.0);
    final percent = (value * 100).round();

    final cubit = _cubit;
    if (cubit != null) {
      final readIncreased =
          percent > _lastSavedReadingProgress &&
          (percent - _lastSavedReadingProgress >= 5 || percent == 100);
      final positionMoved = (percent - _lastSavedPosition).abs() >= 5;
      if (readIncreased || positionMoved) {
        if (readIncreased) _lastSavedReadingProgress = percent;
        if (positionMoved) _lastSavedPosition = percent;
        cubit.saveProgress(
          readingProgress: readIncreased ? percent : null,
          readingPosition: positionMoved ? percent : null,
        );
      }
    }

    if ((value - _readingProgress).abs() > 0.005) {
      setState(() => _readingProgress = value);
    }
  }

  void _restoreScrollPosition() {
    if (_restoredScroll) return;
    _restoredScroll = true;

    final savedPosition = _cubit?.readingPosition ?? 0;
    _lastSavedPosition = savedPosition;
    _lastSavedReadingProgress = _cubit?.readingProgress ?? 0;

    if (savedPosition <= 0) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      final max = _scrollController.position.maxScrollExtent;
      if (max <= 0) return;
      final target = (savedPosition.clamp(0, 100) / 100) * max;
      _scrollController.jumpTo(target.clamp(0.0, max).toDouble());
      if ((target / max - _readingProgress).abs() > 0.005) {
        setState(() => _readingProgress = target / max);
      }
    });
  }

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
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) _handleBack();
          },
          child: Scaffold(
            backgroundColor: const Color(0xFF0D0D0D),
            appBar: AppBar(
              backgroundColor: const Color(0xFF232323),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _handleBack,
              ),
              title: Text(
                state.note?.title ?? 'Loading...',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                if (state.note != null) ...[
                  IconButton(
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Color(0xFF9E9E9E),
                    ),
                    tooltip: 'Edit note',
                    onPressed: () => _editNote(state.note!.id),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Color(0xFFE8754A),
                    ),
                    tooltip: 'Delete note',
                    onPressed: () =>
                        _confirmDeleteNote(state.note!.id, state.note!.title),
                  ),
                ],
              ],
            ),
            body: _buildBody(state),
            bottomNavigationBar: _buildProgressBar(context, state),
          ),
        );
      },
    );
  }

  Widget _buildBody(NoteReaderState state) {
    if (state.status == ReaderStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFE8754A)),
      );
    }
    if (state.status == ReaderStatus.error) {
      return Center(
        child: Text(
          'Error: ${state.error}',
          style: const TextStyle(color: Color(0xFFFFB59B)),
        ),
      );
    }
    if (state.note == null) {
      return const Center(child: Text('Note not found'));
    }

    _restoreScrollPosition();
    final contentMd = MarkdownUtils.prepare(state.note!.contentMd);
    final segments = ShortcodeParser.parse(contentMd);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _updateReadingProgress(),
    );

    return Stack(
      children: [
        SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.note!.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF5F5F5),
                ),
              ),
              const SizedBox(height: 24),
              ...segments.map(
                (segment) => segment.when(
                  text: (markdown) => MarkdownBody(
                    data: markdown,
                    extensionSet: md.ExtensionSet.gitHubFlavored,
                    styleSheet: readerMarkdownStyleSheet(),
                    builders: {'pre': MarkdownMermaidBuilder()},
                  ),
                  question: (questionId) {
                    final question = state.note!.questions.firstWhere(
                      (q) => q.when(
                        multipleChoice: (id, _, _, _, _, _) => id == questionId,
                        trueFalse: (id, _, _, _, _) => id == questionId,
                      ),
                      orElse: () => const Question.multipleChoice(
                        id: '',
                        prompt: 'Question not found',
                        options: [],
                        correctOptionIndex: 0,
                      ),
                    );
                    return QuestionWidget(
                      question: question,
                      onAnswered: (id, answer) =>
                          _cubit?.answerQuestion(id, answer),
                    );
                  },
                  mermaid: (chartId) => MermaidWidget(
                    chartId: chartId,
                    definition: state.note!.mermaidCharts[chartId] ?? '',
                  ),
                  image: (assetId) {
                    final asset = state.note!.assets[assetId];
                    if (asset == null) return const SizedBox.shrink();
                    print(
                      '[Reader] rendering image: assetId=$assetId, noteId=${state.note!.id}',
                    );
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
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
        if (state.isCompleted) _buildCompletionOverlay(state),
      ],
    );
  }

  int _currentPositionPercent() {
    if (_scrollController.hasClients) {
      final max = _scrollController.position.maxScrollExtent;
      if (max > 0) {
        return ((_scrollController.offset / max) * 100).round().clamp(0, 100);
      }
    }
    return (_readingProgress * 100).round().clamp(0, 100);
  }

  Future<void> _handleBack() async {
    if (_isLeaving) return;
    _isLeaving = true;

    final position = _currentPositionPercent();
    await _cubit?.saveProgress(
      readingProgress: position,
      readingPosition: position,
    );
    if (!mounted) return;

    // Refresh the lists behind the reader so the card percentage is current.
    context.read<HomeCubit>().load(showLoading: false);
    context.read<LibraryCubit>().load(showLoading: false);

    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/');
    }
  }

  Future<void> _editNote(String noteId) async {
    final position = _currentPositionPercent();
    await _cubit?.saveProgress(
      readingProgress: position,
      readingPosition: position,
    );
    if (!mounted) return;
    await context.push('/editor/$noteId');
    if (!mounted) return;
    await _cubit?.loadNote(noteId);
  }

  Future<void> _confirmDeleteNote(String noteId, String title) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF232323),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFF2E2E2E)),
        ),
        title: const Text(
          'Delete note?',
          style: TextStyle(
            color: Color(0xFFF5F5F5),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "$title"? This action cannot be undone.',
          style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
              elevation: 0,
            ),
            child: const Text(
              'Delete',
              style: TextStyle(
                color: Color(0xFF0D0D0D),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await context.read<DeleteNoteUseCase>()(noteId);
      if (!mounted) return;

      // Refresh the lists behind the reader before navigating home.
      await Future.wait([
        context.read<HomeCubit>().load(showLoading: false),
        context.read<LibraryCubit>().load(showLoading: false),
      ]);
      if (!mounted) return;
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not delete note: $e')));
    }
  }

  Widget _buildProgressBar(BuildContext context, NoteReaderState state) {
    if (state.note == null) return const SizedBox.shrink();

    final bottomInset = MediaQuery.of(context).padding.bottom;
    final hasQuestions = state.totalQuestions > 0;
    final positionPercent = _currentPositionPercent();
    final readPercent = (_cubit?.readingProgress ?? 0).clamp(0, 100);

    return Container(
      // Keep the bar background under the system navigation area, but its
      // content above the Android/iOS bottom inset.
      padding: EdgeInsets.fromLTRB(16, 10, 16, 10 + bottomInset),
      decoration: const BoxDecoration(
        color: Color(0xFF232323),
        border: Border(top: BorderSide(color: Color(0xFF2E2E2E), width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _ReaderStat(
                icon: Icons.auto_stories_outlined,
                label: 'Read $readPercent%',
                accent: true,
              ),
              if (hasQuestions) ...[
                const SizedBox(width: 8),
                _ReaderStat(
                  icon: Icons.quiz_outlined,
                  label:
                      '${state.answers.length}/${state.totalQuestions} questions',
                ),
              ],
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$positionPercent% of note',
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: positionPercent / 100,
              backgroundColor: const Color(0xFF2E2E2E),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFE8754A),
              ),
              minHeight: 4,
            ),
          ),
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
          decoration: BoxDecoration(
            color: const Color(0xFF232323),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF2E2E2E)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.workspace_premium,
                size: 64,
                color: Color(0xFFE8754A),
              ),
              const SizedBox(height: 16),
              const Text(
                'Lesson complete!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF5F5F5),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${state.answers.length}/${state.totalQuestions} correct',
                style: const TextStyle(fontSize: 18, color: Color(0xFFE8754A)),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE8754A),
                  foregroundColor: const Color(0xFF0D0D0D),
                  minimumSize: const Size(200, 48),
                ),
                child: const Text(
                  'Back to home',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReaderStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool accent;

  const _ReaderStat({
    required this.icon,
    required this.label,
    this.accent = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = accent ? const Color(0xFFE8754A) : const Color(0xFF9E9E9E);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: accent
            ? const Color(0xFFE8754A).withValues(alpha: 0.12)
            : const Color(0xFF2E2E2E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: accent
              ? const Color(0xFFE8754A).withValues(alpha: 0.4)
              : const Color(0xFF3A3A3A),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
