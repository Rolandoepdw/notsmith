---
title: Sección 3 — Feature: Editor (base)
description: flutter_quill integration, toolbar custom, conversión MD↔Delta, guardado
status: ready
---

# Tasks — Sección 3: Editor (base)

## 3.1 Editor Page

- [ ] Crear `lib/features/editor/presentation/pages/editor_page.dart`:
  - StatefulWidget con `QuillController`
  - AppBar con título "Editor", botones: back, preview toggle, save, more
  - Body: `QuillEditor.basic(controller: _controller)`
  - Modo preview: `QuillEditor.basic(controller: _previewController, readOnly: true)`
  - Toggle entre edit/preview con crossfade animation

## 3.2 Editor Toolbar

- [ ] Crear `lib/features/editor/presentation/widgets/editor_toolbar.dart`:
  - `SingleChildScrollView` horizontal con botones de formato
  - Botones: Bold, Italic, H1, H2, Bullet List, Numbered List, Blockquote
  - Separador + botones de componentes: Question, Mermaid, Image, Audio
  - Separador + botón AI (Forge AI)
  - Usar widgets de `flutter_quill`: `QuillToolbarToggleStyleButton`, etc.
  - Botones custom para shortcodes

## 3.3 Editor Cubit

- [ ] Crear `lib/features/editor/presentation/cubit/editor_cubit.dart`:
  - States: `EditorInitial`, `EditorLoading`, `EditorEditing`, `EditorSaving`, `EditorSaved`, `EditorError`
  - Métodos: `loadLesson(id)`, `newLesson()`, `updateTitle()`, `updateContent()`, `togglePreview()`, `save()`, `export()`

## 3.4 Editor State

- [ ] Crear `lib/features/editor/presentation/cubit/editor_state.dart`:
  - `EditorState` con freezed
  - Campos: status, lessonId, title, contentMd, isPreviewMode, isDirty, error

## 3.5 Conversión MD ↔ Delta

- [ ] Crear `lib/features/editor/data/services/markdown_converter.dart`:
  - `String markdownToDelta(String md)` usando `markdown_quill`
  - `String deltaToMarkdown(Delta delta)` usando `markdown_quill`
  - Configurar `MarkdownToDelta` con extensiones GitHub Flavored

## 3.6 Autoguardado

- [ ] Implementar autoguardado en EditorCubit:
  - Timer de 30 segundos de inactividad
  - Indicador "Guardado ✓" con fade in/out
  - Indicador "Guardando..." con spinner

## 3.7 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-3): Editor base with flutter_quill`
