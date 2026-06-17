import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';
import 'package:notsmith/features/lessons/domain/entities/question.dart';

class ImportService {
  static final ImportService instance = ImportService._();
  ImportService._();

  Future<Lesson> importLesson(String nsmithPath) async {
    final tempDir = await Directory.systemTemp.createTemp('notsmith_import_');

    try {
      // Rename .nsmith to .zip and extract
      final zipPath = nsmithPath.replaceAll('.nsmith', '.zip');
      await File(nsmithPath).copy(zipPath);

      final bytes = await File(zipPath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);

      // Extract files
      for (final file in archive) {
        final filename = p.join(tempDir.path, file.name);
        if (file.isFile) {
          final outFile = File(filename);
          await outFile.create(recursive: true);
          await outFile.writeAsBytes(file.content as List<int>);
        } else {
          await Directory(filename).create(recursive: true);
        }
      }

      // Parse lesson.json
      final jsonFile = File(p.join(tempDir.path, 'lesson.json'));
      if (!await jsonFile.exists()) {
        throw Exception('Invalid .nsmith file: lesson.json not found');
      }

      final jsonStr = await jsonFile.readAsString();
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;

      // Validate version
      final version = json['version'] as String?;
      if (version == null) {
        throw Exception('Invalid .nsmith file: missing version');
      }

      // Extract tags from content_md (auto tags)
      final contentMd = json['content_md'] as String? ?? '';
      final autoTags = _extractTags(contentMd);
      final manualTags = (json['tags'] as List?)?.cast<String>() ?? [];
      final allTags = {...autoTags, ...manualTags}.toList();

      // Parse questions
      final questions = <Question>[];
      final questionsJson = json['questions'] as Map<String, dynamic>?;
      if (questionsJson != null) {
        for (final entry in questionsJson.entries) {
          final q = entry.value as Map<String, dynamic>;
          final type = q['type'] as String;
          if (type == 'multiple_choice') {
            questions.add(Question.multipleChoice(
              id: entry.key,
              prompt: q['prompt'] as String,
              options: (q['options'] as List).cast<String>(),
              correctOptionIndex: q['correct_option_index'] as int,
              explanationCorrect: q['explanation_correct'] as String?,
              explanationIncorrect: q['explanation_incorrect'] as String?,
            ));
          } else if (type == 'true_false') {
            questions.add(Question.trueFalse(
              id: entry.key,
              prompt: q['prompt'] as String,
              correctAnswer: q['correct_answer'] as bool,
              explanationCorrect: q['explanation_correct'] as String?,
              explanationIncorrect: q['explanation_incorrect'] as String?,
            ));
          }
        }
      }

      // Copy assets to permanent location
      final lessonId = json['id'] as String;
      final appDir = await getApplicationDocumentsDirectory();
      final lessonAssetsDir = Directory(p.join(appDir.path, 'lessons', lessonId, 'assets'));
      await lessonAssetsDir.create(recursive: true);

      final assetsJson = json['assets'] as Map<String, dynamic>? ?? {};
      final assets = <String, AssetRef>{};
      for (final entry in assetsJson.entries) {
        final a = entry.value as Map<String, dynamic>;
        final type = a['type'] as String;
        final src = a['src'] as String;

        // Copy asset file
        final srcFile = File(p.join(tempDir.path, src));
        if (await srcFile.exists()) {
          final destDir = Directory(p.join(lessonAssetsDir.path, type == 'image' ? 'images' : 'audio'));
          await destDir.create(recursive: true);
          final destPath = p.join(destDir.path, p.basename(src));
          await srcFile.copy(destPath);
          assets[entry.key] = AssetRef(type: type, src: destPath, alt: a['alt'] as String?, caption: a['caption'] as String?);
        }
      }

      // Build Lesson entity
      final lesson = Lesson(
        id: lessonId,
        title: json['title'] as String,
        contentMd: contentMd,
        coverImageSrc: json['cover_image'] as String?,
        questions: questions,
        mermaidCharts: (json['mermaid_charts'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, v as String)),
        assets: assets,
        tags: allTags,
        collectionIds: [],
        isFavorite: false,
        createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at'] as int? ?? DateTime.now().millisecondsSinceEpoch),
        updatedAt: DateTime.fromMillisecondsSinceEpoch(json['updated_at'] as int? ?? DateTime.now().millisecondsSinceEpoch),
      );

      return lesson;
    } finally {
      // Cleanup temp
      await tempDir.delete(recursive: true);
    }
  }

  List<String> _extractTags(String contentMd) {
    final tagRegex = RegExp(r'#(\w+)');
    return tagRegex.allMatches(contentMd).map((m) => m.group(1)!).toSet().toList();
  }
}
