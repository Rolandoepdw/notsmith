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

  Future<String> exportLesson(Lesson lesson) async {
    final tempDir = await Directory.systemTemp.createTemp('notsmith_export_');
    final assetsDir = Directory(p.join(tempDir.path, 'assets'));
    await assetsDir.create(recursive: true);

    // Create lesson.json
    final Map<String, dynamic> lessonJson = {
      'version': '1.0',
      'id': lesson.id,
      'title': lesson.title,
      'content_md': lesson.contentMd,
      if (lesson.coverImageSrc != null) 'cover_image': lesson.coverImageSrc,
      'tags': lesson.tags,
      'questions': <String, dynamic>{},
      'mermaid_charts': lesson.mermaidCharts,
      'assets': <String, dynamic>{},
    };

    // Add questions
    for (final q in lesson.questions) {
      q.when(
        multipleChoice: (id, prompt, options, correctIndex, explCorrect, explIncorrect) {
          lessonJson['questions'][id] = {
            'type': 'multiple_choice',
            'prompt': prompt,
            'options': options,
            'correct_option_index': correctIndex,
            if (explCorrect != null) 'explanation_correct': explCorrect,
            if (explIncorrect != null) 'explanation_incorrect': explIncorrect,
          };
        },
        trueFalse: (id, prompt, correctAnswer, explCorrect, explIncorrect) {
          lessonJson['questions'][id] = {
            'type': 'true_false',
            'prompt': prompt,
            'correct_answer': correctAnswer,
            if (explCorrect != null) 'explanation_correct': explCorrect,
            if (explIncorrect != null) 'explanation_incorrect': explIncorrect,
          };
        },
      );
    }

    // Add assets and copy files
    for (final entry in lesson.assets.entries) {
      final asset = entry.value;
      lessonJson['assets'][entry.key] = {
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

    // Write lesson.json
    final jsonFile = File(p.join(tempDir.path, 'lesson.json'));
    await jsonFile.writeAsString(jsonEncode(lessonJson));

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
    final outputPath = p.join(documentsDir.path, '${lesson.title}.nsmith');
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(zipBytes);

    // Cleanup temp
    await tempDir.delete(recursive: true);

    return outputPath;
  }
}
