---
title: Sección 4 — Feature: Editor (componentes)
description: Shortcodes: preguntas, mermaid, imagen, audio. Modales de inserción.
status: ready
---

# Tasks — Sección 4: Editor (componentes)

## 4.1 Editor Toolbar

- [ ] Crear `lib/features/editor/presentation/widgets/editor_toolbar.dart`:
  - `SingleChildScrollView` horizontal
  - Botones: Bold, Italic, H1, H2, Bullet List, Numbered List, Blockquote
  - Botones de componentes: Question, Mermaid, Image, Audio
  - Botón AI (Forge AI)
  - Usar `QuillToolbarToggleStyleButton` de flutter_quill

## 4.2 Modal Editor de Pregunta

- [ ] Crear `lib/features/editor/presentation/widgets/question_editor_modal.dart`:
  - Bottom sheet con formulario
  - Tipo: Multiple Choice / True False (dropdown)
  - Campo enunciado
  - Opciones (para MC) con marcador de correcta
  - Explicaciones (correcta/incorrecta)
  - Botones: Cancelar, Guardar

## 4.3 Modal Editor Mermaid

- [ ] Crear `lib/features/editor/presentation/widgets/mermaid_editor_modal.dart`:
  - Bottom sheet con campo de código
  - Preview en vivo con WebView
  - Botones: Cancelar, Guardar

## 4.4 Audio Recorder

- [ ] Crear `lib/features/editor/presentation/widgets/audio_recorder_modal.dart`:
  - Bottom sheet con grabación de audio
  - Indicador de duración y nivel
  - Botones: Record, Stop, Preview, Save
  - Usar `record` package

## 4.5 Cover Image Picker

- [ ] Crear `lib/features/editor/presentation/widgets/cover_image_picker.dart`:
  - Widget con imagen de portada o placeholder
  - Tap → file picker
  - Guardar en `assets/images/cover_{id}.png`

## 4.6 Tags Editor

- [ ] Crear `lib/features/editor/presentation/widgets/tags_editor.dart`:
  - Campo de tags con chips
  - Tags manuales + sugeridos del contenido
  - Botón "+ añadir"

## 4.7 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-4): Editor components (shortcodes, modals)`
