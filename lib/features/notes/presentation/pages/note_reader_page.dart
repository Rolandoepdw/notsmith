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
    if (percent > _lastSavedReadingProgress &&
        (percent - _lastSavedReadingProgress >= 5 || percent == 100)) {
      _lastSavedReadingProgress = percent;
      final cubit = _cubit;
      if (cubit != null && cubit.state.totalQuestions == 0) {
        cubit.saveProgress(readingProgress: percent);
      }
    }
    if ((value - _readingProgress).abs() > 0.005) {
      setState(() => _readingProgress = value);
    }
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
              backgroundColor: const Color(0xFF1A1A1A),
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
                if (state.note != null)
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Color(0xFF9E9E9E)),
                    tooltip: 'Note actions',
                    color: const Color(0xFF1A1A1A),
                    onSelected: (value) {
                      final note = state.note!;
                      if (value == 'edit') {
                        _editNote(note.id);
                      } else if (value == 'delete') {
                        _confirmDeleteNote(note.id, note.title);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(
                              Icons.edit_outlined,
                              size: 18,
                              color: Color(0xFFF5F5F5),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Edit note',
                              style: TextStyle(color: Color(0xFFF5F5F5)),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline,
                              size: 18,
                              color: Color(0xFFE8754A),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Delete note',
                              style: TextStyle(color: Color(0xFFE8754A)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            body: _buildBody(state),
            bottomNavigationBar: _buildProgressBar(state),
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
                    styleSheet: _markdownStyleSheet(),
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

  MarkdownStyleSheet _markdownStyleSheet() {
    const text = Color(0xFFF5F5F5);
    const muted = Color(0xFF9E9E9E);
    return MarkdownStyleSheet(
      p: const TextStyle(color: text, fontSize: 16, height: 1.65),
      h1: const TextStyle(
        color: text,
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      h2: const TextStyle(
        color: text,
        fontSize: 21,
        fontWeight: FontWeight.w700,
        height: 1.35,
      ),
      h3: const TextStyle(
        color: text,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      h4: const TextStyle(
        color: text,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      h5: const TextStyle(
        color: text,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      h6: const TextStyle(
        color: text,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      strong: const TextStyle(color: text, fontWeight: FontWeight.w700),
      em: const TextStyle(color: text, fontStyle: FontStyle.italic),
      a: const TextStyle(
        color: Color(0xFFE8754A),
        decoration: TextDecoration.underline,
      ),
      code: const TextStyle(
        color: Color(0xFFE8754A),
        backgroundColor: Color(0xFF1A1A1A),
        fontFamily: 'JetBrainsMono',
        fontSize: 13,
      ),
      // Custom pre builders already draw their own surface; keep this
      // wrapper invisible so diagrams/code blocks don't get a double border.
      codeblockDecoration: const BoxDecoration(),
      codeblockPadding: EdgeInsets.zero,
      blockquote: const TextStyle(
        color: muted,
        fontStyle: FontStyle.italic,
        height: 1.5,
      ),
      blockquoteDecoration: const BoxDecoration(
        color: Color(0xFF151515),
        border: Border(left: BorderSide(color: Color(0xFFE8754A), width: 3)),
      ),
      blockquotePadding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      listBullet: const TextStyle(
        color: Color(0xFFE8754A),
        fontSize: 16,
        height: 1.65,
      ),
      listBulletPadding: const EdgeInsets.only(right: 8),
      horizontalRuleDecoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF252525))),
      ),
      tableBorder: TableBorder.all(color: const Color(0xFF252525)),
      tableHead: const TextStyle(color: text, fontWeight: FontWeight.w700),
      tableBody: const TextStyle(color: text),
      tableCellsPadding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      blockSpacing: 12,
    );
  }

  int _currentReadingPercent() {
    final local = (_readingProgress * 100).round();
    if (local > 0) return local;
    return _cubit?.readingProgress ?? 0;
  }

  Future<void> _handleBack() async {
    if (_isLeaving) return;
    _isLeaving = true;

    await _cubit?.saveProgress(readingProgress: _currentReadingPercent());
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
    await _cubit?.saveProgress(readingProgress: _currentReadingPercent());
    if (!mounted) return;
    await context.push('/editor/$noteId');
    if (!mounted) return;
    await _cubit?.loadNote(noteId);
  }

  Future<void> _confirmDeleteNote(String noteId, String title) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFF252525)),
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
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not delete note: $e')));
    }
  }

  Widget _buildProgressBar(NoteReaderState state) {
    if (state.note == null) return const SizedBox.shrink();

    final hasQuestions = state.totalQuestions > 0;
    final maxExtent = _scrollController.hasClients
        ? _scrollController.position.maxScrollExtent
        : 0.0;
    final persistedProgress = (_cubit?.readingProgress ?? 0) / 100;
    final readingProgress = !_scrollController.hasClients
        ? persistedProgress
        : maxExtent <= 0
        ? 1.0
        : (_readingProgress > 0 ? _readingProgress : persistedProgress);
    final progress = hasQuestions
        ? state.answers.length / state.totalQuestions
        : readingProgress;
    final label = hasQuestions
        ? '${state.answers.length} of ${state.totalQuestions} questions'
        : '${(readingProgress * 100).round()}% read';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        border: Border(top: BorderSide(color: Color(0xFF252525), width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: const Color(0xFF252525),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFE8754A),
                ),
                minHeight: 4,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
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
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF252525)),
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
