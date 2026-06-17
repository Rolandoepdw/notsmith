---
title: Feature — Import/Export
description: Importar y exportar archivos .nsmith
---

# 07 — Feature: Import/Export

## Exportar

### Flujo

```
Usuario pulsa [⋮] → [Exportar]
  → Serializar lección actual a lesson.json
  → Crear directorio temporal
  → Copiar lesson.json + assets referenciados
  → Comprimir como ZIP
  → Renombrar .zip → .nsmith
  → Mostrar share sheet (compartir/guardar)
```

### Cubit

```dart
class ExportCubit extends Cubit<ExportState> {
  Future<void> exportLesson(Lesson lesson) async {
    emit(ExportState.exporting());
    try {
      // 1. Serializar
      final json = LessonDto.fromEntity(lesson).toJson();
      // 2. Crear temp dir
      final tempDir = await Directory.systemTemp.createTemp('notsmith_export');
      // 3. Escribir lesson.json
      final jsonFile = File('${tempDir.path}/lesson.json');
      await jsonFile.writeAsString(jsonEncode(json));
      // 4. Copiar assets
      await _copyAssets(lesson.assets, tempDir);
      // 5. Comprimir
      final bytes = await _zipDirectory(tempDir);
      // 6. Guardar .nsmith
      final output = File('${tempDir.path}/${lesson.title}.nsmith');
      await output.writeAsBytes(bytes);
      // 7. Share
      await Share.shareXFiles([XFile(output.path)]);
      emit(ExportState.success());
    } catch (e) {
      emit(ExportState.error(e.toString()));
    }
  }
}
```

## Importar

### Flujo

```
Usuario pulsa [📥] en Home
  → file_picker abre selector de archivos
  → Selecciona .nsmith
  → Renombrar a .zip
  → Descomprimir a directorio temporal
  → Parsear lesson.json
  → Validar formato (versión, campos requeridos)
  → Copiar assets a app_data/lessons/{id}/assets/
  → Registrar en SQLite
  → Limpiar temporal
  → Navegar al lector de la lección importada
```

### Validación

```dart
class NsmithValidator {
  static ValidationResult validate(Map<String, dynamic> json) {
    final errors = <String>[];

    if (!json.containsKey('version')) errors.add('Falta campo version');
    if (!json.containsKey('id')) errors.add('Falta campo id');
    if (!json.containsKey('title')) errors.add('Falta campo title');
    if (!json.containsKey('content_md')) errors.add('Falta campo content_md');

    final version = json['version'] as String?;
    if (version != null && !_isSupportedVersion(version)) {
      errors.add('Versión $version no soportada');
    }

    return ValidationResult(errors.isEmpty, errors);
  }
}
```

### Cubit

```dart
class ImportCubit extends Cubit<ImportState> {
  Future<void> importFromPicker() async {
    emit(ImportState.picking());
    final result = await FilePicker.platform.pickFiles(
      type: ExtensionType.custom,
      allowedExtensions: ['nsmith'],
    );
    if (result == null) return;
    await importFromFile(result.files.single.path!);
  }

  Future<void> importFromFile(String path) async {
    emit(ImportState.importing());
    try {
      // 1. Renombrar y descomprimir
      final zipPath = path.replaceAll('.nsmith', '.zip');
      await File(path).copy(zipPath);
      final bytes = await File(zipPath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);

      // 2. Extraer lesson.json
      final jsonFile = archive.firstWhere((f) => f.name == 'lesson.json');
      final jsonStr = utf8.decode(jsonFile.content as List<int>);
      final lessonJson = jsonDecode(jsonStr) as Map<String, dynamic>;

      // 3. Validar
      final validation = NsmithValidator.validate(lessonJson);
      if (!validation.isValid) {
        emit(ImportState.error('Archivo inválido: ${validation.errors.join(", ")}'));
        return;
      }

      // 4. Copiar assets
      final lessonId = lessonJson['id'] as String;
      final assetsDir = await _getAssetsDirectory(lessonId);
      for (final file in archive) {
        if (file.name.startsWith('assets/')) {
          final outFile = File('${assetsDir.path}/${file.name.replaceFirst("assets/", "")}');
          await outFile.create(recursive: true);
          await outFile.writeAsBytes(file.content as List<int>);
        }
      }

      // 5. Registrar en DB
      final lesson = LessonDto.fromJson(lessonJson).toEntity();
      await _repository.save(lesson);

      emit(ImportState.success(lessonId));
    } catch (e) {
      emit(ImportState.error(e.toString()));
    }
  }
}
```

## File Association

Ver [[03-formato-nsmith]] para configuración de AndroidManifest.xml e Info.plist.
