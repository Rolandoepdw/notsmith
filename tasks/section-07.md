---
title: Sección 7 — IA Assistant
description: IA integrada en editor con sugerencias y rollback
status: ready
---

# Tasks — Sección 7: IA Assistant

## 7.1 AI Service

- [ ] Crear `lib/features/ai_assistant/data/services/ai_service.dart`:
  - `sendPrompt(prompt, currentContent, currentQuestions)` → API REST
  - Usar DeepSeek API (configurable)
  - Manejo de errores y rate limiting

## 7.2 AI Panel Widget

- [ ] Crear `lib/features/ai_assistant/presentation/widgets/ai_panel.dart`:
  - Panel deslizable desde abajo
  - Input de texto para prompts
  - Botones rápidos: "Generar preguntas", "Mejorar contenido", "Añadir diagrama", "Revisar calidad"
  - Área de respuesta con typewriter effect
  - Botones: [Aplicar] [Descartar]

## 7.3 Rollback System

- [ ] Crear `lib/features/ai_assistant/domain/entities/snapshot.dart`:
  - `EditorSnapshot` con: id, contentMd, questions, timestamp, aiPrompt, changeDescription
- [ ] Crear `lib/features/ai_assistant/presentation/widgets/rollback_timeline.dart`:
  - Timeline con nodos por cada cambio de IA
  - Botón "Restaurar" por cada snapshot

## 7.4 AI Cubit

- [ ] Crear `lib/features/ai_assistant/presentation/cubit/ai_cubit.dart`:
  - States: idle, loading, responding, error
  - Métodos: sendPrompt(), applyChanges(), discardChanges(), restoreSnapshot()

## 7.5 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-7): AI Assistant with rollback system`
