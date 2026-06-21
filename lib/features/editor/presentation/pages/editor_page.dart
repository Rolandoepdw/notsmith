import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_quill/flutter_quill.dart' show QuillController, QuillEditor;
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:notsmith/core/services/autosave_preferences.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_form_state.dart';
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
  late final AutoSavePreferences _autoSavePrefs;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<EditorCubit>();
    _autoSavePrefs = context.read<AutoSavePreferences>();
    if (widget.noteId != null) {
      _cubit.loadNote(widget.noteId!);
    } else {
      _cubit.newNote();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditorCubit, EditorFormState>(
      listener: (context, state) {
        if (_titleController.text != state.title) {
          _titleController.text = state.title;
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
                      onPressed: state.isDirty ? _cubit.save : null,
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
        body: Column(
          children: [
            EditorToolbar(
              controller: _cubit.controller,
              onInsertQuestion: () => _showQuestionModal(),
              onInsertMermaid: () => _showMermaidModal(),
              onInsertImage: () => _pickImage(),
              onInsertAudio: () => _showAudioRecorder(),
              onOpenAi: () => _showAiPanel(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: 'Note Title...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Color(0xFF616161)),
                ),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF5F5F5),
                ),
                onChanged: _cubit.updateTitle,
              ),
            ),
            Expanded(
              child: BlocBuilder<EditorCubit, EditorFormState>(
                buildWhen: (previous, current) =>
                    previous.isPreviewMode != current.isPreviewMode,
                builder: (context, state) {
                  return state.isPreviewMode
                      ? _buildPreview(state)
                      : _buildEditor();
                },
              ),
            ),
            BlocBuilder<EditorCubit, EditorFormState>(
              buildWhen: (previous, current) =>
                  previous.status != current.status,
              builder: (context, state) {
                if (state.status == EditorStatus.saving) {
                  return const Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 12,
                          height: 12,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 8),
                        Text('Guardando...',
                            style: TextStyle(color: Color(0xFF9E9E9E))),
                      ],
                    ),
                  );
                }
                if (state.status == EditorStatus.saved) {
                  return const Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check,
                            color: Color(0xFF41E185), size: 16),
                        SizedBox(width: 8),
                        Text('Guardado ✓',
                            style: TextStyle(color: Color(0xFF41E185))),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditor() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: QuillEditor.basic(controller: _cubit.controller),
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
            color: Color(0xFFF5F5F5), fontSize: 16, height: 1.6),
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
        final assetsDir = Directory(p.join(appDir.path, 'notes', noteId, 'assets', 'images'));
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al importar imagen: $e')),
        );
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
        title: const Text('Aplicar cambios de IA', style: TextStyle(color: Color(0xFFF5F5F5))),
        content: const Text(
          '¿Cómo quieres aplicar los cambios?',
          style: TextStyle(color: Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _cubit.appendContent(newContent);
            },
            child: const Text('Añadir al final', style: TextStyle(color: Color(0xFF9E9E9E))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _cubit.replaceContent(newContent);
            },
            child: const Text('Reemplazar todo', style: TextStyle(color: Color(0xFFFFB4AB))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              // Insert at cursor position
              _cubit.insertShortcode(newContent);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE8754A)),
            child: const Text('Insertar en cursor', style: TextStyle(color: Color(0xFF0D0D0D))),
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
                  top: BorderSide(color: Color(0xFF252525), width: 1)),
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
                      borderRadius: BorderRadius.circular(2)),
                ),
                const Text('Opciones',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF5F5F5))),
                const SizedBox(height: 16),
                const Text('Imagen de portada',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF5F5F5))),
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
                const Text('Tags',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF5F5F5))),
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
              ],
            ),
          );
        },
      ),
    );
  }
}
