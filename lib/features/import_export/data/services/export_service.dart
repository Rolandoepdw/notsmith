import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';

class ExportService {
  static final ExportService instance = ExportService._();
  ExportService._();

  Future<String> exportNote(Lesson note) async {
    final tempDir = await Directory.systemTemp.createTemp('notsmith_export_');
    final assetsDir = Directory(p.join(tempDir.path, 'assets'));
    await assetsDir.create(recursive: true);

    // Create note.json with camelCase keys
    final Map<String, dynamic> noteJson = {
      'version': '1.0',
      'id': note.id,
      'title': note.title,
      'contentMd': note.contentMd,
      if (note.coverImageSrc != null) 'coverImage': note.coverImageSrc,
      'tags': note.tags,
      'questions': <String, dynamic>{},
      'mermaidCharts': note.mermaidCharts,
      'assets': <String, dynamic>{},
    };

    // Add questions
    for (final q in note.questions) {
      q.when(
        multipleChoice: (id, prompt, options, correctIndex, explCorrect, explIncorrect) {
          noteJson['questions'][id] = {
            'type': 'multiple_choice',
            'prompt': prompt,
            'options': options,
            'correctOptionIndex': correctIndex,
            if (explCorrect != null) 'explanationCorrect': explCorrect,
            if (explIncorrect != null) 'explanationIncorrect': explIncorrect,
          };
        },
        trueFalse: (id, prompt, correctAnswer, explCorrect, explIncorrect) {
          noteJson['questions'][id] = {
            'type': 'true_false',
            'prompt': prompt,
            'correctAnswer': correctAnswer,
            if (explCorrect != null) 'explanationCorrect': explCorrect,
            if (explIncorrect != null) 'explanationIncorrect': explIncorrect,
          };
        },
      );
    }

    // Add assets and copy files
    for (final entry in note.assets.entries) {
      final asset = entry.value;
      noteJson['assets'][entry.key] = {
        'type': asset.type,
        'src': asset.src,
        if (asset.alt != null) 'alt': asset.alt,
        if (asset.caption != null) 'caption': asset.caption,
      };

      // Copy asset file
      final srcFile = File(asset.src);
      if (await srcFile.exists()) {
        final destDir = Directory(p.join(assetsDir.path, asset.type == 'image' ? 'images' : 'audio'));
        await destDir.create(recursive: true);
        await srcFile.copy(p.join(destDir.path, p.basename(asset.src)));
      }
    }

    // Write note.json
    final jsonFile = File(p.join(tempDir.path, 'note.json'));
    await jsonFile.writeAsString(jsonEncode(noteJson));

    // Create ZIP
    final archive = Archive();
    await for (final entity in tempDir.list(recursive: true)) {
      if (entity is File) {
        final relativePath = p.relative(entity.path, from: tempDir.path);
        final bytes = await entity.readAsBytes();
        archive.addFile(ArchiveFile(relativePath, bytes.length, bytes));
      }
    }

    final zipBytes = ZipEncoder().encode(archive);
    if (zipBytes == null) throw Exception('Failed to create ZIP');

    // Write .nsmith file
    final documentsDir = await getApplicationDocumentsDirectory();
    final outputPath = p.join(documentsDir.path, '${note.title}.nsmith');
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(zipBytes);

    // Cleanup temp
    await tempDir.delete(recursive: true);

    return outputPath;
  }
}
