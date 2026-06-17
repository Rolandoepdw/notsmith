import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class CoverImagePicker extends StatelessWidget {
  final String? currentCoverPath;
  final Function(String path) onImageSelected;

  const CoverImagePicker({
    super.key,
    this.currentCoverPath,
    required this.onImageSelected,
  });

  Future<void> _pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return;

    final sourcePath = result.files.single.path!;
    final appDir = await getApplicationDocumentsDirectory();
    final coversDir = Directory(p.join(appDir.path, 'covers'));
    await coversDir.create(recursive: true);

    final fileName = 'cover_${DateTime.now().millisecondsSinceEpoch}${p.extension(sourcePath)}';
    final destPath = p.join(coversDir.path, fileName);
    await File(sourcePath).copy(destPath);

    onImageSelected(destPath);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _pickImage,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF252525)),
            ),
            child: currentCoverPath != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(currentCoverPath!),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  )
                : const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_photo_alternate, size: 32, color: Color(0xFF616161)),
                      SizedBox(height: 8),
                      Text('Añadir imagen de portada', style: TextStyle(color: Color(0xFF616161), fontSize: 12)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
