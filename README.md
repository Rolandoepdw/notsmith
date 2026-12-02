<p align="center">
  <img src="docs/cover.jpg" width="100%" alt="Notsmith — Notas y lecciones interactivas" />
</p>

<h1 align="center">Notsmith</h1>

<p align="center">
  <strong>Forja tus lecciones. Enseña mejor.</strong><br/>
  Notas y lecciones interactivas en Markdown, creadas para docentes.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white" />
  <img alt="Dart" src="https://img.shields.io/badge/Dart-3.12-0175C2?style=flat-square&logo=dart&logoColor=white" />
  <img alt="Platforms" src="https://img.shields.io/badge/Android%20%7C%20iOS%20%7C%20Windows-232323?style=flat-square" />
  <img alt="Tests" src="https://img.shields.io/badge/tests-107%20passing-E8754A?style=flat-square" />
  <img alt="Status" src="https://img.shields.io/badge/status-MVP-E8754A?style=flat-square" />
</p>

> Notsmith es una aplicación Flutter para crear, editar, importar/exportar y leer **lecciones interactivas** en Markdown. Combina un editor enriquecido, componentes embebidos (preguntas, diagramas Mermaid, imágenes y audio) y un asistente de IA multi-proveedor, todo funcionando de forma local.

---

## Tabla de contenidos

- [¿Qué es Notsmith?](#qué-es-notsmith)
- [Características](#características)
- [Stack tecnológico](#stack-tecnológico)
- [Proveedores de IA](#proveedores-de-ia)
- [Formato `.nsmith`](#formato-nsmith)
- [Arquitectura](#arquitectura)
- [Primeros pasos](#primeros-pasos)
- [Testing](#testing)
- [Sistema de diseño](#sistema-de-diseño)
- [Documentación](#documentación)
- [Roadmap y limitaciones conocidas](#roadmap-y-limitaciones-conocidas)

---

## ¿Qué es Notsmith?

Notsmith está pensado para profesores que quieren preparar contenido educativo interactivo sin depender de herramientas técnicas complejas.

- Escribe en Markdown con un editor visual basado en Quill.
- Lee las notas en una vista limpia, con tablas, código y diagramas.
- Inserta componentes interactivos mediante shortcodes.
- Genera, mejora y revisa contenido con distintos proveedores de IA.
- Empaqueta cada lección como un archivo `.nsmith` portable.

La app está diseñada para funcionar **offline first**. La IA es opcional y se configura con la clave del proveedor que prefieras.

---

## Características

| Área | Qué incluye | Estado |
| --- | --- | :---: |
| **Notas** | CRUD, favoritos, colecciones, tags, búsqueda y progreso | ✅ |
| **Editor** | Quill, Markdown, títulos, portada, tags, auto-guardado y preview | ✅ |
| **Componentes** | Preguntas, Mermaid, imágenes y audio | ✅ |
| **Lector** | Markdown GFM, tablas, código, Mermaid y preguntas interactivas | ✅ |
| **Progreso** | % leído acumulado y reanudación en la última posición | ✅ |
| **IA** | OpenRouter, DeepSeek, Gemini y OpenCode Go | ✅ |
| **Import/Export** | Archivos `.nsmith` (ZIP + assets) | ✅ |
| **Auth** | Google Sign-In y sesión local | ✅ |
| **Backup** | Servicio base para Google Drive | 🚧 |
| **Diseño** | Forge Industrial, monocromático y responsive | ✅ |

### Detalles que vale la pena mencionar

- **Progreso de lectura real:** se guarda por separado el máximo leído (que nunca baja) y la última posición de scroll. Al reabrir una nota, vuelves donde la dejaste, aunque ya hayas leído más.
- **Cards honestas:** Home y Biblioteca muestran el porcentaje acumulado leído; la barra del lector muestra la posición actual.
- **IA enfocada:** si pides un diagrama, la respuesta se reduce al bloque Mermaid, sin introducciones ni alternativas, para que puedas insertarlo directamente.
- **Preview con Markdown real:** la vista previa del editor usa el mismo render del lector, incluyendo tablas y Mermaid.

---

## Stack tecnológico

| Capa | Tecnología |
| --- | --- |
| Framework | Flutter / Dart |
| Estado | `flutter_bloc` + Cubits |
| Modelos | `freezed`, `json_serializable` |
| DI | `get_it` + `injectable` |
| Navegación | `go_router` |
| Base de datos | SQLite (`sqflite`, `sqflite_common_ffi` en escritorio) |
| Editor | `flutter_quill` + `markdown_quill` |
| Render Markdown | `flutter_markdown_plus` + `markdown` |
| Diagramas | `webview_flutter` + Mermaid |
| Audio | `record`, `just_audio` |
| Archivos | `file_picker`, `archive`, `path_provider` |
| IA | `dio` |
| Auth | `google_sign_in` |

---

## Proveedores de IA

El asistente se configura desde **Settings → AI Assistant**.

| Proveedor | Modelos | Notas |
| --- | --- | --- |
| **OpenRouter** | Catálogo público, con modelos gratuitos | Útil para empezar sin coste |
| **DeepSeek** | `deepseek-chat`, `deepseek-reasoner` | API compatible con OpenAI |
| **Google Gemini** | Familia Gemini | Requiere API key de Google AI |
| **OpenCode Go** | `deepseek-v4.1-flash`, `deepseek-v4-pro`, `glm-5.3`, `kimi-k3` y más | Suscripción de OpenCode; modelos filtrados a `chat-completions` |

La clave y el modelo se guardan localmente con `SharedPreferences`. El botón **Test** valida la configuración del proveedor. En OpenCode Go se valida contra el catálogo de modelos para evitar falsos negativos con modelos de razonamiento.

---

## Formato `.nsmith`

Un archivo `.nsmith` es un ZIP renombrado:

```text
mi_leccion.nsmith
├── note.json
└── assets/
    ├── images/
    └── audio/
```

`note.json` contiene el contenido Markdown, metadatos, preguntas, diagramas y referencias a assets. La app puede importar y exportar este formato sin conexión.

### Shortcodes de componentes

| Shortcode | Componente |
| --- | --- |
| `{{question:id}}` | Pregunta interactiva |
| `{{mermaid:id}}` | Diagrama Mermaid almacenado |
| `{{image:assets/images/foo.png}}` | Imagen |
| `{{audio:assets/audio/foo.m4a}}` | Audio |

El Markdown también admite tablas GFM y bloques cercados con lenguaje, incluyendo bloques `mermaid`.

---

## Arquitectura

Clean Architecture ligera, organizada por features. Las dependencias apuntan hacia el dominio y la UI solo conoce Cubits y casos de uso.

```mermaid
flowchart LR
    UI["Flutter UI<br/>Pages · Widgets"] --> C["Cubits"]
    C --> UC["Use Cases"]
    UC --> R["Repositories"]
    R --> DB[("SQLite")]
    R --> FS[("Assets locales")]
    C --> AI["AI Providers<br/>OpenRouter · DeepSeek · Gemini · OpenCode Go"]
```

<details>
<summary><strong>Ver estructura del proyecto</strong></summary>

```text
lib/
├── core/
│   ├── constants/        # Colores, tipografía, constantes
│   ├── database/         # DatabaseHelper y migraciones
│   ├── di/               # GetIt / injectable
│   ├── providers/        # Providers globales
│   ├── router/           # go_router
│   ├── services/         # Auto-save, permisos
│   ├── theme/            # ThemeData Forge Industrial
│   └── utils/            # Markdown, helpers
├── features/
│   ├── ai_assistant/     # Proveedores, Cubit y panel de IA
│   ├── auth/             # Google Sign-In y backup base
│   ├── editor/           # Editor Quill y componentes
│   ├── import_export/    # .nsmith
│   └── notes/            # Notas, lector, búsqueda, home y librería
├── shared/
│   ├── animations/
│   └── widgets/          # NoteCard, BottomNav, logo...
└── main.dart
```

</details>

---

## Primeros pasos

### Requisitos

- Flutter con Dart `^3.12.2`
- Android Studio / Xcode / Visual Studio según la plataforma
- En Windows, activar **Developer Mode** para que Flutter pueda usar symlinks de plugins

### Instalación

```bash
git clone <repo-url>
cd notsmith
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

> `build_runner` genera los archivos de `freezed` e `injectable`. Es necesario después de cambiar modelos o módulos de DI.

### Configurar la IA (opcional)

1. Abre **Settings → AI Assistant**.
2. Elige un proveedor.
3. Pega tu API key.
4. Pulsa **Test** y guarda.
5. En el editor, abre el asistente con el icono de Notsmith AI.

---

## Testing

```bash
flutter analyze --no-pub
flutter test --no-pub
```

Cobertura actual:

- **107 tests** de unidad y widgets.
- Tests de cubits, repositorios, base de datos, parser de Markdown, formatter de IA, tablas, progreso y restauración de scroll.
- Base de datos aislada en memoria por archivo de test.

---

## Sistema de diseño

**Forge Industrial**: una estética de yunque, acero y calor de forja. Monocromática, con un único acento cromático.

| Rol | Color |
| --- | --- |
| Primario / Forge Orange | `#E8754A` |
| Base | `#0D0D0D` |
| Superficie | `#232323` |
| Borde / acero | `#2E2E2E` |
| Plata del logo | `#B1B1B1` |
| Texto principal | `#F5F5F5` |
| Texto secundario | `#9E9E9E` |

Tipografías: **Geist** para estructura, **Inter** para lectura y **JetBrains Mono** para código y metadatos.

El logo combina un yunque con una pluma y vive en `assets/images/`.

---

## Documentación

La documentación completa del proyecto está en [`notsmith_doc/`](notsmith_doc/):

- [Índice de documentación](notsmith_doc/00-index.md)
- [Visión y roadmap](notsmith_doc/01-vision.md)
- [Arquitectura](notsmith_doc/02-arquitectura.md)
- [Formato `.nsmith`](notsmith_doc/03-formato-nsmith.md)
- [Lecciones](notsmith_doc/04-lessons.md)
- [Editor](notsmith_doc/05-editor.md)
- [Asistente IA](notsmith_doc/06-ai-assistant.md)
- [Import / Export](notsmith_doc/07-import-export.md)
- [Animaciones](notsmith_doc/08-animaciones.md)
- [Auth y Backup](notsmith_doc/10-auth-backup.md)

---

## Roadmap y limitaciones conocidas

- [ ] Backup/restore real en Google Drive (el servicio base ya existe).
- [ ] Vista de detalle de colecciones (la ruta actual es un placeholder).
- [ ] Edición WYSIWYG de tablas en Quill (hoy se ven como Markdown en edición y se renderizan en preview/lector).
- [ ] Persistencia de definiciones de preguntas y diagramas desde sus modales del editor.
- [ ] Icono de lanzador para Android/iOS a partir del logo.
- [ ] Preview de audio en el grabador.

---

<p align="center">
  <sub>Hecho con Flutter, café y bastante acero.</sub>
</p>
