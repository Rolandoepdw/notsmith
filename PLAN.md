---
title: Plan de Implementación
description: Plan maestro de implementación de Notsmith
version: 0.1.0
status: active
---

# PLAN — Implementación de Notsmith

## Resumen

Plan de implementación por secciones. Cada sección se ejecuta en orden. Antes de iniciar cada sección se genera su archivo `tasks/section-NN.md` con checklist atómico y tests.

## Stack resumido

- **Flutter** + **flutter_quill** (editor) + **markdown_quill** (conversión MD↔Delta)
- **markdown_widget** (render MD en lector) + **webview_flutter** (mermaid offline)
- **record** (grabación de audio) + **file_picker** (importar assets)
- **flutter_bloc** (Cubits) + **freezed** (modelos) + **sqflite** (datos relacionales)
- **shared_preferences** (config) + **path_provider** (archivos) + **go_router** (navegación)

## Secciones

### Sección 1 — Scaffolding y Core
Estructura del proyecto, tema, DI, router, constants, utilidades base.

### Sección 2 — Base de Datos y Datos
SQLite helper, datasources, repositories, migraciones, models DTO.

### Sección 3 — Feature: Editor (base)
flutter_quill integration, toolbar custom, conversión MD↔Delta, guardado.

### Sección 4 — Feature: Editor (componentes)
Shortcodes: preguntas, mermaid, imagen, audio. Modales de inserción.

### Sección 5 — Feature: Editor (extras)
Audio recording, cover image, tags editor, integrador IA (UI del panel).

### Sección 6 — Feature: Lector de Lecciones
Parsing de shortcodes, render interactivo, preguntas con feedback, mermaid, audio player, progreso.

### Sección 7 — Feature: Home, Búsqueda, Colecciones
Home page, listas, favoritos, colecciones, búsqueda con #tags.

### Sección 8 — Feature: Import/Export
ZIP unpack, lesson.json parse, share sheet, file association.

### Sección 9 — Feature: IA Assistant
API integration, rollback system, snapshots, apply/discard changes.

### Sección 10 — Animaciones y Polish
Sistema de animaciones transversal, splash screen, feedback visual.

### Sección 11 — Auth y Backup
Google Sign-In, perfil de usuario, backup/restore en Google Drive.

## Tests

Los tests se incluyen en cada sección como subtasks:
- **Unit tests:** Use cases, repos, cubits, utils (mockito)
- **Widget tests:** Pantallas principales, componentes críticos (flutter_test)
- **Integration tests:** Flujos crujientes (import → leer → responder, editor → guardar → exportar)

## Notas

- El código se genera completo y funcional, no stubs
- Se usa `build_runner` para generar freezed/json_serializable/injectable
- Cada sección verifica build exitoso antes de pasar a la siguiente
- El plan es vivo: se ajusta si surgen imprevistos

## Navegación

- [[00-index.md]] — Índice de documentación
- [[02-arquitectura]] — Arquitectura detallada
- [[03-formato-nsmith]] — Formato .nsmith
- [[04-lessons]] — Feature lecciones
- [[05-editor]] — Feature editor
- [[06-ai-assistant]] — Feature IA
- [[07-import-export]] — Feature import/export
- [[08-animaciones]] — Sistema de animaciones
