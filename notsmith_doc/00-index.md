---
title: Notsmith
description: Documentación principal del proyecto Notsmith
project: notsmith
version: 0.1.0
status: active
---

# 🔨 Notsmith

> Forja tus lecciones. Enseña mejor.

Aplicación mobile (Flutter) para crear, editar, importar/exportar y leer **lecciones interactivas** en formato Markdown con componentes incrustados. Dirigida a profesores que quieren crear contenido educativo interactivo sin conocimientos técnicos.

## Identidad

| Propiedad       | Valor                                                                    |
| --------------- | ------------------------------------------------------------------------ |
| **Nombre**      | Notsmith                                                                 |
| **Extensión**   | `.nsmith`                                                                |
| **Tagline**     | Forja tus lecciones. Enseña mejor.                                       |
| **Tema visual** | Oscuro, limpio, animado                                                  |
| **Logo**        | Yunque estilizado con destello de forja y una pluma escribiendo sobre el |

## Stack

| Capa | Tecnología |
|---|---|
| Framework | Flutter (Dart) |
| Plataformas | iOS, Android, Web (secundario) |
| Estado | flutter_bloc (Cubits) |
| DB relacional | SQLite (sqflite) |
| Preferencias | shared_preferences |
| Editor | flutter_quill |
| Conversión MD↔Delta | markdown_quill |
| Renderizado MD | markdown_widget |
| Diagramas | webview_flutter + mermaid (offline) |
| Audio recording | record |
| Empaquetado | archive (ZIP → `.nsmith`) |
| Modelos | freezed + json_serializable |
| DI | get_it + injectable |
| Files | path_provider |

## Estructura del Proyecto

Ver [[02-arquitectura]] para detalle completo.

```
notsmith/
├── notsmith_doc/          ← Documentación del proyecto (Obsidian-style)
├── lib/
│   ├── core/              ← Errores, utils, extensiones, constants
│   ├── features/
│   │   ├── lessons/       ← Feature: lecciones (CRUD, lectura, progreso, colecciones, favoritos, tags, búsqueda)
│   │   ├── editor/        ← Feature: editor de lecciones (flutter_quill, audio recording, cover, tags)
│   │   ├── ai_assistant/  ← Feature: asistente IA integrado en editor
│   │   └── import_export/ ← Feature: importar/exportar .nsmith
│   ├── shared/            ← Widgets compartidos, tema, routing, animations
│   └── main.dart
├── assets/
│   ├── fonts/
│   ├── images/
│   ├── animations/        ← Lottie / Rive
│   └── mermaid/           ← mermaid.min.js empaquetado local
└── pubspec.yaml
```

## Formato `.nsmith`

Archivo ZIP renombrado con estructura:

```
mi_leccion.nsmith  →  (renombrar a .zip)
├── lesson.json           ← Lección serializada
└── assets/
    ├── images/
    └── audio/
```

Ver [[03-formato-nsmith]] para especificación completa.

## Features

| Feature | Descripción | Status |
|---|---|---|
| [[04-lessons]] | CRUD de lecciones, lectura, progreso, colecciones, favoritos, tags, búsqueda | 🔜 MVP |
| [[05-editor]] | Editor MD con flutter_quill, componentes, audio recording, cover, tags | 🔜 MVP |
| [[06-ai-assistant]] | IA integrada en editor con rollback | 🔜 MVP |
| [[07-import-export]] | Importar/exportar `.nsmith` | 🔜 MVP |
| [[08-animaciones]] | Sistema de animaciones de la app | 🔜 MVP |
| [[10-auth-backup]] | Autenticación Google + Backup Google Drive | 🔜 MVP |

## Criterios de Éxito

- App funcional en iOS y Android
- Editor funcional que permite crear y exportar lecciones
- Formato `.nsmith` que se importa y renderiza correctamente
- Funciona 100% offline
- IA integrada en el editor con rollback de cambios
- Animaciones fluidas en toda la interfaz
- Código limpio, documentado, digno de portfolio

## Navegación

- [[01-vision]] — Visión del proyecto, principios, roadmap
- [[02-arquitectura]] — Clean Architecture, capas, DI
- [[03-formato-nsmith]] — Especificación del formato `.nsmith`
- [[04-lessons]] — Feature: lecciones
- [[05-editor]] — Feature: editor
- [[06-ai-assistant]] — Feature: asistente IA
- [[07-import-export]] — Feature: import/export
- [[08-animaciones]] — Sistema de animaciones
- [[09-stitch-prompt]] — Prompt para Stitch (UI generation)
