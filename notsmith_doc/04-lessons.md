---
title: Feature — Lecciones
description: CRUD de lecciones, lectura interactiva, progreso
---

# 04 — Feature: Lecciones

## Responsabilidades

- Listar lecciones importadas/creadas
- Leer lección con componentes interactivos
- Rastrear progreso por lección
- Eliminar lecciones
- Organizar lecciones en **colecciones**
- Marcar/desmarcar **favoritos**
- Asociar **tags** (manuales + automáticos del contenido)
- **Búsqueda** por texto libre y `#tags`
- Cover image por lección

## Pantallas

### Home Page

```
┌──────────────────────────────────┐
│  🔨 Notsmith     [🔍] [+] [📥]  │
├──────────────────────────────────┤
│  🔍 Buscar... #tag               │
├──────────────────────────────────┤
│  📁 Colecciones                  │
│  ┌─────┐ ┌─────┐ ┌─────┐       │
│  │ 📚  │ │ 💰  │ │ ➕  │       │
│  │All  │ │Econ │ │New  │       │
│  └─────┘ └─────┘ └─────┘       │
├──────────────────────────────────┤
│  ⭐ Favoritos                    │
│  ┌────────────────────────────┐  │
│  │ 📖 Lección 1          ⭐   │  │
│  │    ████████░░ 80%          │  │
│  │    #economía #finanzas     │  │
│  └────────────────────────────┘  │
├──────────────────────────────────┤
│  📖 Todas las lecciones          │
│  ┌────────────────────────────┐  │
│  │ 📖 Lección 2               │  │
│  │    ██░░░░░░░░ 20%          │  │
│  │    #historia               │  │
│  └────────────────────────────┘  │
│  ┌────────────────────────────┐  │
│  │ 📖 Lección 3          ✅   │  │
│  │    Completada              │  │
│  │    #ciencia                │  │
│  └────────────────────────────┘  │
└──────────────────────────────────┘
```

- `[🔍]` → Abre búsqueda (texto libre + `#tags`)
- `[+]` → Crear nueva lección
- `[📥]` → Importar `.nsmith`
- Tap en colección → filtra lecciones por colección
- Tap en lección → navegación al lector
- Swipe/long-press → opciones (eliminar, exportar, mover a colección, favorito)
- Tags visibles como chips debajo de cada lección
- Cover image se muestra como thumbnail si existe

### Search

Campo de búsqueda con soporte Obsidian-style:

- Texto libre → busca en `title` y `content_md` (FTS5)
- `#tag` → filtra por `lesson_tags`
- Combinación: `"capital #economía"` → texto + tag
- Resultados en tiempo real mientras se escribe
- Historial de búsquedas recientes (últimas 10)

### Lesson Reader Page

Renderiza `content_md` parseando shortcodes:

```
┌──────────────────────────────────┐
│  ←  Lección 1           [⋮]     │
├──────────────────────────────────┤
│                                  │
│  # Introducción a la Economía    │
│                                  │
│  La economía estudia cómo...     │
│                                  │
│  ┌────────────────────────────┐  │
│  │ ❓ ¿Qué es la escasez?     │  │
│  │                            │  │
│  │  ○ Recursos ilimitados     │  │
│  │  ● Recursos limitados ✓    │  │
│  │  ○ No hay necesidades      │  │
│  │                            │  │
│  │  ✅ Correcto! La escasez   │  │
│  │  es cuando los recursos    │  │
│  │  son limitados...          │  │
│  └────────────────────────────┘  │
│                                  │
│  ┌────────────────────────────┐  │
│  │  [Diagrama Mermaid]        │  │
│  │  ┌──────────────────────┐  │  │
│  │  │  graph TD render     │  │  │
│  │  └──────────────────────┘  │  │
│  └────────────────────────────┘  │
│                                  │
│  ████████████░░░░ 75%            │
│                                  │
└──────────────────────────────────┘
```

## Cubits

### `LessonsCubit`

| State | Descripción |
|---|---|
| `initial` | Sin datos cargados |
| `loading` | Cargando lecciones de DB |
| `success` | Lista de lecciones disponible |
| `error` | Error al cargar |

| Método | Acción |
|---|---|
| `loadLessons()` | Carga todas las lecciones de SQLite |
| `loadFavorites()` | Carga lecciones favoritas |
| `loadByCollection(collectionId)` | Filtra por colección |
| `deleteLesson(id)` | Elimina lección + assets + progreso |
| `toggleFavorite(id)` | Marca/desmarca favorito |
| `addToCollection(lessonId, collectionId)` | Añade lección a colección |
| `removeFromCollection(lessonId, collectionId)` | Quita lección de colección |
| `addTag(lessonId, tag)` | Añade tag manual |
| `removeTag(lessonId, tag)` | Quita tag |
| `importLesson(path)` | Importa archivo `.nsmith` |

### `CollectionsCubit`

| State | Descripción |
|---|---|
| `loading` | Cargando colecciones |
| `success` | Lista de colecciones |
| `error` | Error |

| Método | Acción |
|---|---|
| `loadCollections()` | Carga todas las colecciones |
| `createCollection(name, icon, color)` | Crea nueva colección |
| `deleteCollection(id)` | Elimina colección |
| `updateCollection(id, ...)` | Actualiza datos de colección |

### `SearchCubit`

| State | Descripción |
|---|---|
| `idle` | Sin búsqueda activa |
| `searching` | Buscando |
| `results` | Resultados encontrados |
| `empty` | Sin resultados |

| Método | Acción |
|---|---|
| `search(query)` | Busca por texto + tags (`#tag`) |
| `searchByTag(tag)` | Filtra por tag |
| `clearSearch()` | Limpia búsqueda |
| `saveToHistory(query)` | Guarda en historial |
| `getRecentSelections()` | Historial de búsquedas |

### `LessonReaderCubit`

| State | Descripción |
|---|---|
| `loading` | Cargando lección |
| `active` | Leyendo, tracking respuestas |
| `completed` | Todas las preguntas respondidas |

| Método | Acción |
|---|---|
| `loadLesson(id)` | Carga lección + progreso guardado |
| `answerQuestion(qId, answer)` | Registra respuesta, valida, actualiza progreso |
| `updateReadingTime(seconds)` | Actualiza tiempo de lectura |
| `markCompleted()` | Marca lección como completada |

## Parsing de Shortcodes

El `content_md` se parsea con regex:

```dart
final shortcodeRegex = RegExp(r'\{\{(question|mermaid|image|audio):(\w+)\}\}');

List<ContentSegment> parseContent(String md) {
  // Split por regex → lista de segmentos
  // Cada segmento es: TextSegment | ShortcodeSegment
}
```

```dart
@freezed
class ContentSegment with _$ContentSegment {
  const factory ContentSegment.text({
    required String markdown,
  }) = TextSegment;

  const factory ContentSegment.question({
    required String questionId,
  }) = QuestionSegment;

  const factory ContentSegment.mermaid({
    required String chartId,
  }) = MermaidSegment;

  const factory ContentSegment.image({
    required String assetId,
  }) = ImageSegment;

  const factory ContentSegment.audio({
    required String assetId,
  }) = AudioSegment;
}
```

## Mermaid Offline

> **Crítico:** La app funciona 100% offline. No se usa CDN.

El JS de Mermaid se empaqueta como asset local:

```
assets/mermaid/mermaid.min.js
```

El WebView carga HTML local:

```html
<!DOCTYPE html>
<html>
<head>
  <script src="file:///android_asset/flutter_assets/assets/mermaid/mermaid.min.js"></script>
</head>
<body>
  <div class="mermaid">
    {{MERMAID_DEFINITION}}
  </div>
  <script>mermaid.initialize({startOnLoad:true, theme:'dark'});</script>
</body>
</html>
```

## Progreso

Se registra en tabla `progress`:

- `questions_answered` / `total_questions` → barra de progreso
- `completed` → pantalla de completado al 100%
- `last_opened_at` → ordenamiento "continuar leyendo"
- `reading_time_seconds` → tiempo total acumulado de lectura

## Tags (automáticos + manuales)

**Automáticos:** Al guardar una lección, se parsea el `content_md` buscando `#tag` estilo Obsidian. Se extraen y guardan en `lesson_tags` con `source = 'auto'`.

**Manuales:** El usuario puede añadir/remover tags desde el editor o desde la pantalla de detalle de la lección. Se guardan con `source = 'manual'`.

**Sincronización:** Si el usuario edita el contenido y cambia/elimina tags, los tags automáticos se re-extracten en el siguiente guardado. Los manuales persisten.

```dart
List<String> extractTags(String contentMd) {
  final tagRegex = RegExp(r'#(\w+)');
  return tagRegex.allMatches(contentMd)
    .map((m) => m.group(1)!)
    .toSet()
    .toList();
}
```
