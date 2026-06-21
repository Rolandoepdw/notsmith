import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ImageViewerWidget extends StatelessWidget {
  final String assetId;
  final String src;
  final String? alt;
  final String? caption;

  const ImageViewerWidget({
    super.key,
    required this.assetId,
    required this.src,
    this.alt,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    // Resolve relative path to absolute
    final Future<String> absolutePath = _resolvePath(src);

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
            child: FutureBuilder<String>(
              future: absolutePath,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Container(height: 150, color: const Color(0xFF1A1A1A),
                    child: const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A))));
                }
                final file = File(snapshot.data!);
                if (!file.existsSync()) {
                  return Container(height: 150, color: const Color(0xFF1A1A1A),
                    child: const Center(child: Icon(Icons.broken_image, color: Color(0xFF616161), size: 48)));
                }
                return Image.file(file, width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(height: 150, color: const Color(0xFF1A1A1A),
                    child: const Center(child: Icon(Icons.broken_image, color: Color(0xFF616161), size: 48))));
              },
            ),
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

  Future<String> _resolvePath(String src) async {
    if (src.startsWith('/')) return src; // Already absolute
    // Relative path like "assets/images/xxx.png"
    // Need to find the note directory
    final appDir = await getApplicationDocumentsDirectory();
    // Try to find the file in notes directory
    final notesDir = Directory('${appDir.path}/notes');
    if (await notesDir.exists()) {
      // Search for the file in all note directories
      final entities = await notesDir.list(recursive: true).toList();
      for (final entity in entities) {
        if (entity.path.endsWith(src)) return entity.path;
      }
    }
    // Fallback: try app documents directory
    return '${appDir.path}/$src';
  }
}
