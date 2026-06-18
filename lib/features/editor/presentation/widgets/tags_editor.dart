import 'package:flutter/material.dart';

class TagsEditor extends StatefulWidget {
  final List<String> currentTags;
  final List<String> suggestedTags;
  final Function(List<String>) onTagsChanged;

  const TagsEditor({
    super.key,
    required this.currentTags,
    this.suggestedTags = const [],
    required this.onTagsChanged,
  });

  @override
  State<TagsEditor> createState() => _TagsEditorState();
}

class _TagsEditorState extends State<TagsEditor> {
  final _controller = TextEditingController();
  late List<String> _tags;

  @override
  void initState() {
    super.initState();
    _tags = List.from(widget.currentTags);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTag(String tag) {
    final cleanTag = tag.trim().replaceAll('#', '');
    if (cleanTag.isNotEmpty && !_tags.contains(cleanTag)) {
      setState(() {
        _tags.add(cleanTag);
      });
      widget.onTagsChanged(_tags);
    }
    _controller.clear();
  }

  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
    widget.onTagsChanged(_tags);
  }

  @override
  Widget build(BuildContext context) {
    final availableSuggestions = widget.suggestedTags.where((t) => !_tags.contains(t)).toList();

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tags input
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Tags',
              hintText: 'Escribe un tag y presiona Enter',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.tag, color: Color(0xFF9E9E9E)),
            ),
            style: const TextStyle(color: Color(0xFFF5F5F5)),
            onSubmitted: _addTag,
          ),
          const SizedBox(height: 12),
          // Current tags
          if (_tags.isNotEmpty) ...[
            const Text('Tags actuales:', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tags.map((tag) {
                return Chip(
                  label: Text('#$tag', style: const TextStyle(fontSize: 12, color: Color(0xFFE8754A))),
                  backgroundColor: const Color(0xFFE8754A).withValues(alpha: 0.1),
                  side: const BorderSide(color: Color(0xFFE8754A)),
                  deleteIcon: const Icon(Icons.close, size: 16, color: Color(0xFFE8754A)),
                  onDeleted: () => _removeTag(tag),
                );
              }).toList(),
            ),
          ],
          // Suggested tags
          if (availableSuggestions.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text('Sugeridos del contenido:', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableSuggestions.map((tag) {
                return ActionChip(
                  label: Text('#$tag', style: const TextStyle(fontSize: 12)),
                  backgroundColor: const Color(0xFF252525),
                  side: const BorderSide(color: Color(0xFF252525)),
                  labelStyle: const TextStyle(color: Color(0xFF9E9E9E)),
                  onPressed: () => _addTag(tag),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
