import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' show QuillController, QuillEditor;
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
  final String? lessonId;

  const EditorPage({super.key, this.lessonId});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late final EditorCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<EditorCubit>();
    if (widget.lessonId != null) {
      _cubit.loadLesson(widget.lessonId!);
    } else {
      _cubit.newLesson();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditorCubit, EditorFormState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFF0D0D0D),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1A1A1A),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text('Editor'),
            actions: [
              IconButton(
                icon: Icon(state.isPreviewMode ? Icons.edit : Icons.visibility,
                    color: state.isPreviewMode ? const Color(0xFFE8754A) : const Color(0xFF9E9E9E)),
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
          ),
          body: Column(
            children: [
              if (!state.isPreviewMode)
                EditorToolbar(
                  controller: _cubit.controller,
                  onInsertQuestion: () => _showQuestionModal(),
                  onInsertMermaid: () => _showMermaidModal(),
                  onInsertImage: () => _pickImage(),
                  onInsertAudio: () => _showAudioRecorder(),
                  onOpenAi: () => _showAiPanel(),
                ),
              if (!state.isPreviewMode)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Note Title...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Color(0xFF616161)),
                    ),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5)),
                    onChanged: _cubit.updateTitle,
                  ),
                ),
              Expanded(
                child: state.isPreviewMode ? _buildPreview(state) : _buildEditor(),
              ),
              if (state.status == EditorStatus.saving)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2)),
                      SizedBox(width: 8),
                      Text('Guardando...', style: TextStyle(color: Color(0xFF9E9E9E))),
                    ],
                  ),
                ),
              if (state.status == EditorStatus.saved)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, color: Color(0xFF41E185), size: 16),
                      SizedBox(width: 8),
                      Text('Guardado ✓', style: TextStyle(color: Color(0xFF41E185))),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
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
        state.contentMd.isEmpty ? 'Start writing to see preview...' : state.contentMd,
        style: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 16, height: 1.6),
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

  void _pickImage() {
    // TODO: Implement image picker for shortcodes
  }

  void _showAudioRecorder() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AudioRecorderModal(
        onAudioSaved: (path) {
          // TODO: Insert audio shortcode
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
          // TODO: Apply AI changes to editor
        },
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
              border: Border(top: BorderSide(color: Color(0xFF252525), width: 1)),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 16),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: const Color(0xFF252525), borderRadius: BorderRadius.circular(2)),
                ),
                const Text('Opciones', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
                const SizedBox(height: 16),
                // Cover image
                const Text('Imagen de portada', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F5))),
                const SizedBox(height: 8),
                CoverImagePicker(
                  currentCoverPath: _cubit.state.coverImagePath,
                  onImageSelected: (path) => _cubit.setCoverImage(path),
                ),
                const SizedBox(height: 16),
                // Tags
                const Text('Tags', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F5))),
                const SizedBox(height: 8),
                TagsEditor(
                  currentTags: _cubit.state.tags,
                  onTagsChanged: (tags) => _cubit.setTags(tags),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
