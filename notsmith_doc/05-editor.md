---
title: Feature — Editor
description: Editor de lecciones con flutter_quill, preview, componentes
---

# 05 — Feature: Editor

## Responsabilidades

- Crear/editar lecciones en Markdown
- Insertar componentes interactivos (preguntas, mermaid, imagen, audio)
- **Grabar audio** directamente desde el editor (micrófono)
- Preview en vivo del contenido renderizado
- Guardar en SQLite local
- Exportar como `.nsmith`
- Integración con asistente IA
- Gestionar **cover image** de la lección
- Gestionar **tags** (manuales + automáticos del contenido)
- Gestionar **colecciones** a las que pertenece la lección

## Pantallas

### Editor Page

```
┌──────────────────────────────────┐
│  ←  Editor          [👁] [💾] [⋮]│
├──────────────────────────────────┤
│  [B] [I] [H1] [H2] [•] [1.] [❝] │
│  [❓] [📊] [🖼] [🔊] [🤖]        │
├──────────────────────────────────┤
│                                  │
│  # Mi Lección                    │
│                                  │
│  Contenido de la lección en     │
│  markdown. Puedes usar          │
│  **negritas**, *italic*, etc.   │
│                                  │
│  {{question:q1}}                │
│                                  │
│  Más contenido aquí...          │
│                                  │
│                                  │
└──────────────────────────────────┘
```

### Toolbar

| Botón | Acción |
|---|---|
| `[B]` | Negrita |
| `[I]` | Itálica |
| `[H1]` | Header 1 |
| `[H2]` | Header 2 |
| `[•]` | Lista desordenada |
| `[1.]` | Lista ordenada |
| `[❝]` | Blockquote |
| `[❓]` | Insertar pregunta → abre modal |
| `[📊]` | Insertar mermaid → abre modal |
| `[🖼]` | Insertar imagen → file picker |
| `[🔊]` | Insertar audio → file picker |
| `[🤖]` | Abrir panel IA |

### Preview Toggle

`[👁]` alterna entre:
- **Modo edición** → flutter_quill editor
- **Modo preview** → markdown_widget renderizando el contenido

La transición es animada (slide/fade).

## Modales

### Editor de Pregunta

```
┌──────────────────────────────────┐
│  Nueva Pregunta            [✕]  │
├──────────────────────────────────┤
│  Tipo: [Multiple Choice ▼]      │
│                                  │
│  Enunciado:                      │
│  ┌────────────────────────────┐  │
│  │ ¿Cuál es la capital...?    │  │
│  └────────────────────────────┘  │
│                                  │
│  Opciones:                       │
│  ┌──────────────────────┐ [✓]   │
│  │ Madrid               │       │
│  ├──────────────────────┤ [✓]   │
│  │ París                │ ←     │
│  ├──────────────────────┤ [✓]   │
│  │ Roma                 │       │
│  └──────────────────────┘       │
│  [+ Añadir opción]              │
│                                  │
│  ✅ Explicación correcta:        │
│  ┌────────────────────────────┐  │
│  │                            │  │
│  └────────────────────────────┘  │
│  ❌ Explicación incorrecta:      │
│  ┌────────────────────────────┐  │
│  │                            │  │
│  └────────────────────────────┘  │
│                                  │
│         [Cancelar]  [Guardar]    │
└──────────────────────────────────┘
```

### Editor Mermaid

```
┌──────────────────────────────────┐
│  Diagrama Mermaid          [✕]  │
├──────────────────────────────────┤
│  ┌────────────────────────────┐  │
│  │ graph TD                   │  │
│  │   A[Inicio] --> B{Fin?}   │  │
│  │   B -->|Sí| C[Terminar]   │  │
│  │   B -->|No| A             │  │
│  └────────────────────────────┘  │
│                                  │
│  ── Preview ──────────────────   │
│  ┌────────────────────────────┐  │
│  │  [Render mermaid en vivo]  │  │
│  └────────────────────────────┘  │
│                                  │
│         [Cancelar]  [Guardar]    │
└──────────────────────────────────┘
```

### Audio Recorder

El editor permite **grabar audio** directamente con el micrófono del dispositivo:

```
┌──────────────────────────────────┐
│  🎙️ Grabar Audio           [✕]  │
├──────────────────────────────────┤
│                                  │
│         ┌──────────┐            │
│         │  🔴 REC  │            │
│         └──────────┘            │
│                                  │
│  00:12 / 00:30                  │
│  ████████░░░░░░░░░░             │
│                                  │
│  [⏹ Detener]  [▶ Preview]      │
│                                  │
│         [Cancelar]  [Guardar]    │
└──────────────────────────────────┘
```

- `[🔴 REC]` → Inicia grabación (con `record` package)
- `[⏹ Detener]` → Detiene y muestra preview
- `[▶ Preview]` → Reproduce el audio grabado
- `[Guardar]` → Guarda en `assets/audio/audio_{timestamp}.mp3`, inserta `{{audio:audio_1}}`
- Indicador de duración y nivel de audio en tiempo real
- Límite de 5 minutos por grabación

### Cover Image

En la toolbar o en un header del editor:

```
┌──────────────────────────────────┐
│  📷 Cover                        │
│  ┌────────────────────────────┐  │
│  │  [Imagen de portada]       │  │
│  │  Toca para cambiar         │  │
│  └────────────────────────────┘  │
└──────────────────────────────────┘
```

- Tap → file picker para seleccionar imagen
- La imagen se guarda en `assets/images/cover_{id}.png`
- Se muestra como thumbnail en la Home y en el lector
- Opcional — si no hay cover, se muestra placeholder con el título

### Tags Editor

Campo de tags en el editor (debajo del título o en panel lateral):

```
┌──────────────────────────────────┐
│  🏷️ Tags                         │
│  [economía] [finanzas] [+ añadir]│
│                                  │
│  Sugeridos del contenido:        │
│  [#ahorro] [#inversión] [+]      │
└──────────────────────────────────┘
```

- Tags manuales: el usuario escribe o selecciona de sugerencias
- Tags automáticos: se extraen del `content_md` al guardar (estilo Obsidian `#tag`)
- Los tags sugeridos del contenido se muestran pero no se guardan hasta que el usuario los acepta

## Cubits

### `EditorCubit`

| State | Descripción |
|---|---|
| `loading` | Cargando lección existente |
| `editing` | Editor activo, cambios sin guardar |
| `saving` | Guardando en DB |
| `saved` | Cambios guardados |
| `error` | Error al guardar |

| Método | Acción |
|---|---|
| `loadLesson(id)` | Carga lección para editar |
| `newLesson()` | Inicia lección nueva vacía |
| `updateTitle(title)` | Actualiza título |
| `updateContent(delta)` | Actualiza contenido Quill |
| `insertQuestion(question)` | Inserta shortcode de pregunta |
| `insertMermaid(id, def)` | Inserta shortcode de mermaid |
| `insertImage(assetId, path)` | Inserta shortcode de imagen |
| `insertAudio(assetId, path)` | Inserta shortcode de audio |
| `startRecording()` | Inicia grabación de audio |
| `stopRecording()` | Detiene grabación |
| `setCoverImage(path)` | Establece imagen de portada |
| `addTag(tag)` | Añade tag manual |
| `removeTag(tag)` | Quita tag |
| `save()` | Guarda en SQLite (extrae tags automáticos del MD) |
| `export()` | Exporta como `.nsmith` |

### `EditorToolbarCubit`

Maneja estado de la toolbar (formato activo, visibilidad de modales).

## Conversión Quill ↔ Markdown

`flutter_quill` usa formato Delta internamente. Para el `content_md`:

- **Editor → MD:** `QuillController.document.toDelta()` → `markdown_quill` (Delta→MD)
- **MD → Editor:** `markdown_quill` (MD→Delta) → `Document.fromJson()` → `QuillController`

Usar paquete `markdown_quill` para la conversión bidireccional.

## Autoguardado

Cada 30 segundos de inactividad → guardar borrador automáticamente. Indicador sutil: "Guardado ✓" con fade out.
