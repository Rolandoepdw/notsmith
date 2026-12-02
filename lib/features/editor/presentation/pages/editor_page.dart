import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show
        DefaultListBlockStyle,
        DefaultStyles,
        DefaultTextBlockStyle,
        HorizontalSpacing,
        InlineCodeStyle,
        QuillEditor,
        QuillEditorConfig,
        VerticalSpacing;
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
import 'package:notsmith/features/editor/presentation/widgets/editor_embed_builders.dart';
import 'package:notsmith/features/editor/presentation/widgets/editor_toolbar.dart';
import 'package:notsmith/features/editor/presentation/widgets/question_editor_modal.dart';
import 'package:notsmith/features/editor/presentation/widgets/mermaid_editor_modal.dart';
import 'package:notsmith/features/editor/presentation/widgets/cover_image_picker.dart';
import 'package:notsmith/features/editor/presentation/widgets/tags_editor.dart';
import 'package:notsmith/features/editor/presentation/widgets/audio_recorder_modal.dart';
import 'package:notsmith/features/ai_assistant/presentation/widgets/ai_panel.dart';

class EditorPage extends StatefulWidget {
  final String? noteId;

  const EditorPage({super.key, this.noteId});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late final EditorCubit _cubit;
  final _titleController = TextEditingController();
  final _editorScrollController = ScrollController();
  String? _lastLoadedNoteId;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<EditorCubit>();
    if (widget.noteId != null) {
      _cubit.loadNote(widget.noteId!);
    } else {
      _cubit.newNote();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _editorScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditorCubit, EditorFormState>(
      listener: (context, state) {
        if (_titleController.text != state.title) {
          _titleController.text = state.title;
        }
        if (state.status == EditorStatus.editing &&
            state.noteId != null &&
            state.noteId != _lastLoadedNoteId) {
          _lastLoadedNoteId = state.noteId;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_editorScrollController.hasClients) {
              _editorScrollController.jumpTo(0);
            }
          });
        }
      },
      child: Scaffold(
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
          title: const Text('Editor'),
          actions: [
            BlocBuilder<EditorCubit, EditorFormState>(
              buildWhen: (previous, current) =>
                  previous.isPreviewMode != current.isPreviewMode ||
                  previous.isDirty != current.isDirty,
              builder: (context, state) {
                return Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        state.isPreviewMode ? Icons.edit : Icons.visibility,
                        color: state.isPreviewMode
                            ? const Color(0xFFE8754A)
                            : const Color(0xFF9E9E9E),
                      ),
                      onPressed: _cubit.togglePreview,
                      tooltip: state.isPreviewMode ? 'Edit' : 'Preview',
                    ),
                    IconButton(
                      icon: const Icon(Icons.save, color: Color(0xFFE8754A)),
                      onPressed: state.isDirty
                          ? () => _onSavePressed(context)
                          : null,
                      tooltip: 'Save',
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () => _showMoreOptions(context),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<EditorCubit, EditorFormState>(
          buildWhen: (previous, current) =>
              previous.status != current.status ||
              previous.noteId != current.noteId ||
              previous.isPreviewMode != current.isPreviewMode,
          builder: (context, state) {
            return Column(
              children: [
                EditorToolbar(
                  controller: _cubit.controller,
                  onInsertQuestion: () => _showQuestionModal(),
                  onInsertMermaid: () => _showMermaidModal(),
                  onInsertImage: () => _pickImage(),
                  onInsertAudio: () => _showAudioRecorder(),
                  onOpenAi: () => _showAiPanel(),
                ),
                Expanded(
                  child: state.isPreviewMode
                      ? _buildPreview(state)
                      : _buildEditor(),
                ),
                _buildStatusBar(context),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatusBar(BuildContext context) {
    // Let the bar background reach the system navigation area while keeping
    // its content above the Android/iOS bottom inset.
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111111),
        border: Border(top: BorderSide(color: Color(0xFF252525))),
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SizedBox(
        height: 26,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: AnimatedBuilder(
                  animation: _cubit.controller,
                  builder: (context, _) {
                    final plain = _cubit.controller.document.toPlainText();
                    final text = plain.endsWith('\n')
                        ? plain.substring(0, plain.length - 1)
                        : plain;
                    final words = RegExp(r'\S+').allMatches(text).length;
                    final chars = text.length;
                    final offset = _cubit.controller.selection.baseOffset
                        .clamp(0, plain.length)
                        .toInt();
                    final before = plain.substring(0, offset);
                    final line = '\n'.allMatches(before).length + 1;
                    final column = offset - before.lastIndexOf('\n');
                    final minutes = (words / 200).ceil();

                    return Text(
                      '$words words   ·   $chars chars   ·   Ln $line, Col $column'
                      '${words > 0 ? '   ·   ~$minutes min read' : ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF9E9E9E),
                        fontFamily: 'JetBrainsMono',
                        letterSpacing: 0.2,
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<EditorCubit, EditorFormState>(
                buildWhen: (previous, current) =>
                    previous.status != current.status ||
                    previous.isDirty != current.isDirty,
                builder: (context, state) {
                  if (state.status == EditorStatus.saving) {
                    return const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 8,
                          height: 8,
                          child: CircularProgressIndicator(strokeWidth: 1.2),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Saving...',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      ],
                    );
                  }
                  if (state.status == EditorStatus.saved && !state.isDirty) {
                    return const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check, size: 12, color: Color(0xFFE8754A)),
                        SizedBox(width: 4),
                        Text(
                          'Saved',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFFE8754A),
                          ),
                        ),
                      ],
                    );
                  }
                  if (state.isDirty) {
                    return const Text(
                      'Unsaved',
                      style: TextStyle(fontSize: 10, color: Color(0xFF616161)),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  DefaultStyles _editorStyles() {
    const text = Color(0xFFF5F5F5);
    const muted = Color(0xFF9E9E9E);
    const orange = Color(0xFFE8754A);

    return DefaultStyles(
      paragraph: const DefaultTextBlockStyle(
        TextStyle(color: text, fontSize: 16, height: 1.6),
        HorizontalSpacing.zero,
        VerticalSpacing(6, 6),
        VerticalSpacing.zero,
        null,
      ),
      h1: const DefaultTextBlockStyle(
        TextStyle(
          color: text,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
        HorizontalSpacing.zero,
        VerticalSpacing(14, 6),
        VerticalSpacing.zero,
        null,
      ),
      h2: const DefaultTextBlockStyle(
        TextStyle(
          color: text,
          fontSize: 21,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
        HorizontalSpacing.zero,
        VerticalSpacing(12, 6),
        VerticalSpacing.zero,
        null,
      ),
      h3: const DefaultTextBlockStyle(
        TextStyle(
          color: text,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 1.4,
        ),
        HorizontalSpacing.zero,
        VerticalSpacing(10, 4),
        VerticalSpacing.zero,
        null,
      ),
      lists: const DefaultListBlockStyle(
        TextStyle(color: text, fontSize: 16, height: 1.6),
        HorizontalSpacing.zero,
        VerticalSpacing(2, 2),
        VerticalSpacing.zero,
        null,
        null,
      ),
      inlineCode: InlineCodeStyle(
        style: const TextStyle(
          color: orange,
          fontFamily: 'JetBrainsMono',
          fontSize: 14,
        ),
        backgroundColor: const Color(0xFF252525),
        radius: const Radius.circular(4),
      ),
      code: DefaultTextBlockStyle(
        const TextStyle(
          color: text,
          fontFamily: 'JetBrainsMono',
          fontSize: 13,
          height: 1.5,
        ),
        const HorizontalSpacing(12, 12),
        const VerticalSpacing(8, 8),
        VerticalSpacing.zero,
        BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF252525)),
        ),
      ),
      quote: const DefaultTextBlockStyle(
        TextStyle(color: muted, fontStyle: FontStyle.italic, height: 1.5),
        HorizontalSpacing(12, 8),
        VerticalSpacing(6, 6),
        VerticalSpacing.zero,
        BoxDecoration(
          border: Border(left: BorderSide(color: orange, width: 3)),
        ),
      ),
      link: const TextStyle(
        color: orange,
        decoration: TextDecoration.underline,
      ),
      placeHolder: const DefaultTextBlockStyle(
        TextStyle(color: Color(0xFF616161), fontSize: 16, height: 1.6),
        HorizontalSpacing.zero,
        VerticalSpacing(6, 6),
        VerticalSpacing.zero,
        null,
      ),
    );
  }

  Widget _buildEditor() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: QuillEditor.basic(
        controller: _cubit.controller,
        scrollController: _editorScrollController,
        config: QuillEditorConfig(
          customStyles: _editorStyles(),
          embedBuilders: const [DividerEmbedBuilder()],
          unknownEmbedBuilder: const UnknownEmbedBuilder(),
        ),
      ),
    );
  }

  Widget _buildPreview(EditorFormState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Text(
        state.contentMd.isEmpty
            ? 'Start writing to see preview...'
            : state.contentMd,
        style: const TextStyle(
          color: Color(0xFFF5F5F5),
          fontSize: 16,
          height: 1.6,
        ),
      ),
    );
  }

  void _showQuestionModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => QuestionEditorModal(controller: _cubit.controller),
    );
  }

  void _showMermaidModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MermaidEditorModal(controller: _cubit.controller),
    );
  }

  void _pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      if (result != null && result.files.single.path != null) {
        final sourcePath = result.files.single.path!;
        final fileName = p.basename(sourcePath);
        final ext = p.extension(fileName);

        // Copy image to note assets directory
        final appDir = await getApplicationDocumentsDirectory();
        final noteId = _cubit.state.noteId ?? 'temp';
        final assetsDir = Directory(
          p.join(appDir.path, 'notes', noteId, 'assets', 'images'),
        );
        await assetsDir.create(recursive: true);

        final uniqueName = '${DateTime.now().millisecondsSinceEpoch}$ext';
        final destPath = p.join(assetsDir.path, uniqueName);
        print('[Editor] Saving image to: $destPath');
        await File(sourcePath).copy(destPath);
        print('[Editor] Image saved: ${File(destPath).existsSync()}');

        // Insert shortcode at cursor position
        final relativePath = 'assets/images/$uniqueName';
        _cubit.insertShortcode('{{image:$relativePath}}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to import image: $e')));
      }
    }
  }

  void _showAudioRecorder() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AudioRecorderModal(
        noteId: _cubit.state.noteId,
        onAudioSaved: (path) {
          // Insert audio shortcode at cursor position
          final fileName = p.basename(path);
          final relativePath = 'assets/audio/$fileName';
          _cubit.insertShortcode('{{audio:$relativePath}}');
        },
      ),
    );
  }

  void _showAiPanel() {
    final state = _cubit.state;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AiPanel(
        currentContent: state.contentMd,
        onApplyChanges: (newContent) {
          // Show dialog to choose: replace or append
          _showAiApplyDialog(newContent);
        },
      ),
    );
  }

  void _showAiApplyDialog(String newContent) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Apply AI changes',
          style: TextStyle(color: Color(0xFFF5F5F5)),
        ),
        content: const Text(
          'How would you like to apply the changes?',
          style: TextStyle(color: Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _cubit.appendContent(newContent);
            },
            child: const Text(
              'Append to end',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _cubit.replaceContent(newContent);
            },
            child: const Text(
              'Replace all',
              style: TextStyle(color: Color(0xFFE8754A)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              // Insert at cursor position
              _cubit.insertShortcode(newContent);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
            ),
            child: const Text(
              'Insert at cursor',
              style: TextStyle(color: Color(0xFF0D0D0D)),
            ),
          ),
        ],
      ),
    );
  }

  void _onSavePressed(BuildContext context) {
    if (_cubit.state.title.trim().isEmpty) {
      _showTitleSaveDialog(context);
    } else {
      _cubit.save();
    }
  }

  void _showTitleSaveDialog(BuildContext context) {
    final dialogController = TextEditingController(text: _cubit.state.title);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Save Note',
          style: TextStyle(color: Color(0xFFF5F5F5), fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Please enter a title for the note:',
              style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dialogController,
              autofocus: true,
              style: const TextStyle(color: Color(0xFFF5F5F5)),
              decoration: const InputDecoration(
                hintText: 'Note name...',
                hintStyle: TextStyle(color: Color(0xFF616161)),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF252525)),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFE8754A)),
                ),
              ),
              onSubmitted: (val) {
                if (val.trim().isNotEmpty) {
                  _cubit.updateTitle(val.trim());
                  Navigator.pop(ctx);
                  _cubit.save();
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final val = dialogController.text.trim();
              if (val.isNotEmpty) {
                _cubit.updateTitle(val);
                Navigator.pop(ctx);
                _cubit.save();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
            ),
            child: const Text(
              'Save',
              style: TextStyle(color: Color(0xFF0D0D0D)),
            ),
          ),
        ],
      ),
    );
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(
                top: BorderSide(color: Color(0xFF252525), width: 1),
              ),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 16),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF252525),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const Text(
                  'Options',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Note title',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 8),
                BlocBuilder<EditorCubit, EditorFormState>(
                  buildWhen: (previous, current) =>
                      previous.title != current.title,
                  builder: (context, state) {
                    return TextField(
                      controller: _titleController,
                      style: const TextStyle(color: Color(0xFFF5F5F5)),
                      decoration: InputDecoration(
                        hintText: 'Untitled',
                        hintStyle: const TextStyle(color: Color(0xFF616161)),
                        filled: true,
                        fillColor: const Color(0xFF111111),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF252525),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF252525),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFFE8754A),
                          ),
                        ),
                      ),
                      onChanged: _cubit.updateTitle,
                    );
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Cover image',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 8),
                BlocBuilder<EditorCubit, EditorFormState>(
                  buildWhen: (previous, current) =>
                      previous.coverImagePath != current.coverImagePath,
                  builder: (context, state) {
                    return CoverImagePicker(
                      currentCoverPath: state.coverImagePath,
                      onImageSelected: (path) => _cubit.setCoverImage(path),
                    );
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Tags',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 8),
                BlocBuilder<EditorCubit, EditorFormState>(
                  buildWhen: (previous, current) =>
                      previous.tags != current.tags,
                  builder: (context, state) {
                    return TagsEditor(
                      currentTags: state.tags,
                      onTagsChanged: (tags) => _cubit.setTags(tags),
                    );
                  },
                ),
                const SizedBox(height: 24),
                const Divider(color: Color(0xFF252525)),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(
                    Icons.delete_outline,
                    color: Color(0xFFE8754A),
                  ),
                  title: const Text(
                    'Delete note',
                    style: TextStyle(
                      color: Color(0xFFE8754A),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _showDeleteConfirmationDialog(context);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context) {
    final title = _cubit.state.title.isEmpty
        ? 'this note'
        : '"${_cubit.state.title}"';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Delete note?',
          style: TextStyle(
            color: Color(0xFFF5F5F5),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Are you sure you want to delete $title? This action cannot be undone.',
          style: const TextStyle(color: Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final navigator = Navigator.of(context);
              final router = GoRouter.of(context);
              navigator.pop();
              await _cubit.deleteNote();
              if (!mounted) return;
              messenger.showSnackBar(
                const SnackBar(content: Text('Note deleted')),
              );
              if (navigator.canPop()) {
                navigator.pop();
              } else {
                router.go('/');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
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
  }
}
