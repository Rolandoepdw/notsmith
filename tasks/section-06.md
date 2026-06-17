---
title: Sección 6 — Import/Export
description: Importar y exportar archivos .nsmith
status: ready
---

# Tasks — Sección 6: Import/Export

## 6.1 Export Service

- [ ] Crear `lib/features/import_export/data/services/export_service.dart`:
  - `exportLesson(Lesson lesson, String outputPath)`
  - Serializar lesson a lesson.json
  - Crear directorio temporal
  - Copiar assets a assets/{images,audio}/
  - Comprimir con archive (ZIP)
  - Renombrar .zip → .nsmith

## 6.2 Import Service

- [ ] Crear `lib/features/import_export/data/services/import_service.dart`:
  - `importLesson(String nsmithPath)`
  - Renombrar .nsmith → .zip
  - Descomprimir
  - Parsear lesson.json
  - Validar formato
  - Extraer tags automáticos del content_md
  - Copiar assets a app_data/lessons/{id}/assets/
  - Registrar en SQLite

## 6.3 Import/Export Cubit

- [ ] Crear `lib/features/import_export/presentation/cubit/import_export_cubit.dart`:
  - States: initial, importing, exporting, success, error
  - Métodos: `importFromPicker()`, `exportLesson(lesson)`

## 6.4 File Association

- [ ] Configurar AndroidManifest.xml para .nsmith
- [ ] Configurar Info.plist para iOS

## 6.5 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-6): Import/Export .nsmith files`
