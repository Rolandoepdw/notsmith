---
title: Sección 1 — Scaffolding y Core
description: Estructura del proyecto, tema, DI, router, constants, utilidades base
status: ready
---

# Tasks — Sección 1: Scaffolding y Core

## 1.1 Estructura de carpetas

- [ ] Crear estructura de directorios `lib/`:
  ```
  lib/
  ├── core/
  │   ├── constants/
  │   ├── di/
  │   ├── errors/
  │   ├── extensions/
  │   ├── router/
  │   ├── theme/
  │   └── utils/
  ├── features/
  │   ├── lessons/
  │   │   ├── data/
  │   │   ├── domain/
  │   │   └── presentation/
  │   ├── editor/
  │   │   ├── data/
  │   │   ├── domain/
  │   │   └── presentation/
  │   ├── ai_assistant/
  │   │   ├── data/
  │   │   ├── domain/
  │   │   └── presentation/
  │   └── import_export/
  │       ├── data/
  │       ├── domain/
  │       └── presentation/
  ├── shared/
  │   ├── widgets/
  │   ├── animations/
  │   └── utils/
  └── main.dart
  ```

## 1.2 pubspec.yaml

- [ ] Configurar `pubspec.yaml` con todas las dependencias:
  - `flutter_bloc: ^9.1.0`
  - `bloc: ^9.0.0`
  - `freezed: ^3.0.0`
  - `freezed_annotation: ^3.0.0`
  - `json_serializable: ^6.9.0`
  - `json_annotation: ^4.9.0`
  - `get_it: ^8.0.0`
  - `injectable: ^2.5.0`
  - `go_router: ^15.1.0`
  - `sqflite: ^2.4.0`
  - `path_provider: ^2.1.0`
  - `shared_preferences: ^2.5.0`
  - `flutter_quill: ^11.5.1`
  - `markdown_quill: ^4.3.0`
  - `markdown_widget: ^2.3.0`
  - `webview_flutter: ^4.10.0`
  - `record: ^5.2.0`
  - `file_picker: ^8.3.0`
  - `archive: ^4.0.0`
  - `equatable: ^2.0.0`
  - `dio: ^5.8.0`
  - `path: ^1.9.0`
  - `uuid: ^4.5.0`
  - `google_sign_in: ^6.3.0`
  - `googleapis: ^13.0.0`
  - `googleapis_auth: ^1.6.0`
  - `google_sign_in_android: ^6.3.0`
- [ ] Configurar `dev_dependencies`:
  - `build_runner: ^2.4.0`
  - `json_serializable: ^6.9.0`
  - `freezed: ^3.0.0`
  - `injectable_generator: ^2.7.0`
  - `mockito: ^5.4.0`
  - `bloc_test: ^10.0.0`
- [ ] Ejecutar `flutter pub get`

## 1.3 Design System — Colores y Tema

- [ ] Crear `lib/core/theme/app_colors.dart`:
  - Definir todos los colores del Forge Industrial design system
  - `forge-base: #0D0D0D`, `forge-surface: #1A1A1A`, `forge-interaction: #252525`
  - `forge-orange: #E8754A`, `forge-text: #F5F5F5`, `forge-muted: #9E9E9E`
  - `forge-empty: #616161`, `forge-success: #41e185`, `forge-error: #ffb4ab`
- [ ] Crear `lib/core/theme/app_theme.dart`:
  - `ThemeData` dark-only con Material 3
  - ColorScheme basado en Forge Industrial
  - `useMaterial3: true`
  - Sin light mode
- [ ] Crear `lib/core/theme/app_typography.dart`:
  - `display` (32px, 700), `headline-lg` (24px, 700), `headline-md` (20px, 600)
  - `body-lg` (16px, 400), `body-md` (14px, 400)
  - `label-sm` (12px, 500 JetBrains Mono), `code-block` (14px, 400 JetBrains Mono)
- [ ] Crear `lib/core/constants/app_constants.dart`:
  - Bordes (1px), radios (4px, 8px, 12px), espaciado (4px base, 16px screen padding)
  - Duraciones de animación (fast: 200ms, normal: 300ms, slow: 500ms)

## 1.4 Router

- [ [ ] Crear `lib/core/router/app_router.dart`:
  - GoRouter con rutas: `/`, `/lesson/:id`, `/editor`, `/editor/:id`, `/library`, `/settings`, `/collection/:id`
  - Transición personalizada `SlidePageTransition` (slide right + fade)
  - Redirect a `/` por defecto

## 1.5 DI (Dependency Injection)

- [ ] Crear `lib/core/di/injection.dart`:
  - `get_it` + `injectable` setup
  - `configureDependencies()` async function
- [ ] Crear `lib/core/di/modules/` para cada feature

## 1.6 main.dart

- [ ] Configurar `lib/main.dart`:
  - `WidgetsFlutterBinding.ensureInitialized()`
  - `configureDependencies()` (await)
  - `runApp(NotsmithApp())`
  - `MaterialApp.router` con `AppRouter`, `AppTheme.dark`
  - `localizationsDelegates` incluyendo `FlutterQuillLocalizations.delegate`

## 1.7 Assets

- [ ] Crear directorios `assets/fonts/`, `assets/images/`, `assets/mermaid/`
- [ ] Descargar y agregar fuentes Inter y JetBrains Mono a `assets/fonts/`
- [ ] Descargar `mermaid.min.js` y guardar en `assets/mermaid/`
- [ ] Configurar `pubspec.yaml` con assets y fonts

## 1.8 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] `flutter test` — pasa (aunque no hay tests aún)
- [ ] La app compila y muestra una pantalla dark con el tema Forge Industrial
- [ ] Commit: `feat(section-1): Scaffolding and core setup`
