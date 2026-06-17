---
title: Sección 10 — Lector de Lecciones
description: Render interactivo, preguntas con feedback, mermaid, audio player, progreso
status: ready
---

# Tasks — Sección 10: Lector de Lecciones

## 10.1 Lesson Reader Page

- [ ] Crear `lib/features/lessons/presentation/pages/lesson_reader_page.dart`:
  - AppBar con título, botón menú
  - Contenido scrollable con parsing de shortcodes
  - Barra de progreso fija inferior
  - Pantalla de completado (overlay)

## 10.2 Shortcode Parser

- [ ] Crear `lib/features/lessons/domain/services/shortcode_parser.dart`:
  - Regex: `\{\{(question|mermaid|image|audio):(\w+)\}\}`
  - Retorna `List<ContentSegment>` (Text, Question, Mermaid, Image, Audio)

## 10.3 Content Segment Entity

- [ ] Crear `lib/features/lessons/domain/entities/content_segment.dart`:
  - Sealed class con freezed
  - Tipos: TextSegment, QuestionSegment, MermaidSegment, ImageSegment, AudioSegment

## 10.4 Question Widget (Interactive)

- [ ] Crear `lib/features/lessons/presentation/widgets/question_widget.dart`:
  - Multiple Choice: radio buttons con opciones
  - True/False: botones V/F
  - Feedback inmediato (correcto/incorrecto con explicación)
  - Animaciones de feedback

## 10.5 Mermaid Widget

- [ ] Crear `lib/features/lessons/presentation/widgets/mermaid_widget.dart`:
  - WebView con mermaid.min.js local
  - HTML template con tema dark
  - Botones zoom in/out

## 10.6 Audio Player Widget

- [ ] Crear `lib/features/lessons/presentation/widgets/audio_player_widget.dart`:
  - Reproductor con play/pause, barra de progreso, tiempo
  - Usar `audioplayers` package

## 10.7 Image Viewer Widget

- [ ] Crear `lib/features/lessons/presentation/widgets/image_viewer_widget.dart`:
  - Imagen con caption opcional
  - Tap → fullscreen viewer

## 10.8 Lesson Reader Cubit

- [ ] Crear `lib/features/lessons/presentation/cubit/lesson_reader_cubit.dart`:
  - States: loading, active, completed, error
  - Métodos: loadLesson(id), answerQuestion(qId, answer), updateReadingTime(), markCompleted()

## 10.9 Completion Screen

- [ ] Crear `lib/features/lessons/presentation/widgets/completion_screen.dart`:
  - Overlay con animación de celebración
  - Score (X/X correctas)
  - Botón "Volver al inicio"

## 10.10 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-10): Lesson reader with interactive components`
