import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImageViewerWidget extends StatelessWidget {
  final String assetId;
  final String src;
  final String? alt;
  final String? caption;
  final String? noteId;

  const ImageViewerWidget({
    super.key,
    required this.assetId,
    required this.src,
    this.alt,
    this.caption,
    this.noteId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF252525)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: _buildImage(),
          ),
          if (caption != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(caption!, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Color(0xFF9E9E9E))),
            ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (src.startsWith('/')) {
      return _imageFromFile(File(src));
    }
    return FutureBuilder<String>(
      future: _resolvePath(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(height: 150, color: const Color(0xFF1A1A1A),
            child: const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A))));
        }
        return _imageFromFile(File(snapshot.data!));
      },
    );
  }

  Widget _imageFromFile(File file) {
    if (!file.existsSync()) {
      return Container(height: 150, color: const Color(0xFF1A1A1A),
        child: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.broken_image, color: Color(0xFF616161), size: 48),
          SizedBox(height: 8),
          Text('Image not found', style: TextStyle(color: Color(0xFF616161), fontSize: 12)),
        ])));
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 300),
      child: Image.file(file, width: double.infinity, fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Container(height: 150, color: const Color(0xFF1A1A1A),
          child: const Center(child: Icon(Icons.broken_image, color: Color(0xFF616161), size: 48)))),
    );
  }

  Future<String> _resolvePath() async {
    print('[ImageViewer] resolving: src=$src, noteId=$noteId');
    // If noteId is provided, construct the exact path
    if (noteId != null && noteId!.isNotEmpty) {
      final appDir = await getApplicationDocumentsDirectory();
      final filename = p.basename(src);
      print('[ImageViewer] filename=$filename');
      final possiblePaths = [
        p.join(appDir.path, 'notes', noteId!, 'assets', 'images', filename),
        p.join(appDir.path, 'notes', noteId!, 'assets', 'audio', filename),
      ];
      for (final path in possiblePaths) {
        print('[ImageViewer] checking: $path, exists=${File(path).existsSync()}');
        if (File(path).existsSync()) return path;
      }
    }
    // Fallback: search recursively
    final appDir = await getApplicationDocumentsDirectory();
    final notesDir = Directory(p.join(appDir.path, 'notes'));
    if (await notesDir.exists()) {
      try {
        await for (final entity in notesDir.list(recursive: true)) {
          if (entity.path.endsWith(src)) return entity.path;
        }
      } catch (_) {}
    }
    return p.join(appDir.path, src);
  }
}
