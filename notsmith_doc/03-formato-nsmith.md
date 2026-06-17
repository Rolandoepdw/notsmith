---
title: Formato .nsmith
description: Especificación del formato de distribución .nsmith
---

# 03 — Formato `.nsmith`

## Especificación

El archivo `.nsmith` es un **ZIP estándar renombrado** con extensión personalizada.

### Estructura interna

```
leccion.nsmith  →  rename a .zip  →  unzip
├── lesson.json           ← Metadatos + contenido
└── assets/
    ├── images/
    │   ├── img_01.png
    │   └── img_02.jpg
    └── audio/
        ├── audio_01.mp3
        └── audio_02.ogg
```

### lesson.json

```json
{
  "version": "1.0",
  "id": "uuid-v4",
  "title": "Mi Lección",
  "content_md": "# Título\n\nContenido con {{question:q1}} y {{mermaid:m1}}",
  "cover_image": "assets/images/cover.png",
  "tags": ["economía", "finanzas", "ahorro"],
  "questions": {
    "q1": {
      "type": "multiple_choice",
      "prompt": "¿Cuál es la capital de Francia?",
      "options": ["Madrid", "París", "Roma", "Berlín"],
      "correct_option_index": 1,
      "explanation_correct": "Correcto, París es la capital.",
      "explanation_incorrect": "Incorrecto, la capital es París."
    },
    "q2": {
      "type": "true_false",
      "prompt": "El sol es una estrella.",
      "correct_answer": true,
      "explanation_correct": "Correcto, el sol es una estrella de tipo G.",
      "explanation_incorrect": "Incorrecto, el sol sí es una estrella."
    }
  },
  "mermaid_charts": {
    "m1": "graph TD\n  A[Inicio] --> B{Decisión}\n  B -->|Sí| C[Fin]\n  B -->|No| A"
  },
  "assets": {
    "img_01": {
      "type": "image",
      "src": "assets/images/img_01.png",
      "alt": "Descripción de imagen",
      "caption": "Pie de foto opcional"
    },
    "audio_01": {
      "type": "audio",
      "src": "assets/audio/audio_01.mp3"
    }
  }
}
```

**Campos del JSON:**

| Campo | Tipo | Requerido | Descripción |
|---|---|---|---|
| `version` | string | ✅ | Versión del formato (ej: "1.0") |
| `id` | string | ✅ | UUID v4 único |
| `title` | string | ✅ | Título de la lección |
| `content_md` | string | ✅ | Contenido Markdown con shortcodes |
| `cover_image` | string | ❌ | Ruta relativa a la imagen de portada |
| `tags` | string[] | ❌ | Tags asociados a la lección |
| `questions` | object | ✅ | Mapa de preguntas (ID → datos) |
| `mermaid_charts` | object | ❌ | Mapa de diagramas mermaid |
| `assets` | object | ❌ | Mapa de assets multimedia |

## Flujo de Exportación

```
1. Usuario pulsa "Exportar" en el editor
2. Serializar Lesson → lesson.json
3. Crear directorio temporal /tmp/export_{id}/
4. Copiar lesson.json al directorio
5. Copiar assets referenciados a assets/{images,audio}/
6. Comprimir directorio como ZIP (package:archive)
7. Renombrar .zip → .nsmith
8. Compartir/guardar archivo resultante
```

## Flujo de Importación

```
1. Usuario selecciona archivo .nsmith (file_picker)
2. Renombrar .nsmith → .zip
3. Descomprimir a directorio temporal
4. Parsear lesson.json
5. Validar formato (versión, campos requeridos)
6. Copiar assets a directorio permanente de la app:
   /app_data/lessons/{lesson_id}/assets/{images,audio}/
7. Extraer tags automáticos del content_md (#tag estilo Obsidian)
8. Combinar tags automáticos + tags del JSON
9. Registrar lección en SQLite (lessons, questions, mermaid_charts, assets, progress, lesson_tags)
10. Resolver rutas de assets en content_md → rutas locales absolutas
11. Notificar éxito → navegar al lector
```

## File Association

### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<activity android:name=".MainActivity" ...>
  <intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:mimeType="application/zip" />
    <data android:pathPattern=".*\\.nsmith" />
  </intent-filter>
</activity>
```

### iOS (`ios/Runner/Info.plist`)

```xml
<key>CFBundleDocumentTypes</key>
<array>
  <dict>
    <key>CFBundleTypeName</key>
    <string>Notsmith Lesson</string>
    <key>CFBundleTypeExtensions</key>
    <array>
      <string>nsmith</string>
    </array>
    <key>LSHandlerRank</key>
    <string>Owner</string>
  </dict>
</array>
```

## Versionado del Formato

El campo `version` en `lesson.json` permite migraciones futuras. La app debe:

- Rechazar archivos con versión mayor a la soportada
- Migrar archivos de versiones anteriores automáticamente
- Mantener backward compatibility (v1.0 siempre legible)
