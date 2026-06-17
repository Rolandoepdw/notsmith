---
title: Sección 5 — Home, Búsqueda, Colecciones
description: Home page, listas, favoritos, colecciones, búsqueda con #tags
status: ready
---

# Tasks — Sección 5: Home, Búsqueda, Colecciones

## 5.1 Home Page

- [ ] Crear `lib/features/lessons/presentation/pages/home_page.dart`:
  - AppBar con logo "Notsmith", botones: search, add, import
  - Sección "Recent Notes" con lista de lecciones
  - Cada card: icono, título, barra de progreso, porcentaje Tags como chips
  - Sección "Collections" horizontal scroll
  - Sección "Favorites" (solo si hay favoritos)
  - FAB para nueva lección
  - Pull-to-refresh
  - Estado vacío (sin lecciones)

## 5.2 Lesson Card Widget

- [ ] Crear `lib/shared/widgets/lesson_card.dart`:
  - Card con borde 1px forge-interaction
  - Icono, título, progreso, tags
  - Tap → navega al lector
  - Long press → opciones (eliminar, exportar)

## 5.3 Search Page

- [ ] Crear `lib/features/lessons/presentation/pages/search_page.dart`:
  - Campo de búsqueda con soporte `#tag`
  - Resultados en tiempo real
  - Historial de búsquedas recientes
  - Filtros por colección/tag

## 5.4 Search Cubit

- [ ] Crear `lib/features/lessons/presentation/cubit/search_cubit.dart`:
  - States: idle, searching, results, empty
  - Métodos: search(query), searchByTag(tag), clearSearch()

## 5.5 Home Cubit

- [ ] Crear `lib/features/lessons/presentation/cubit/home_cubit.dart`:
  - States: initial, loading, success, error
  - Métodos: loadLessons(), loadFavorites(), loadCollections()

## 5.6 Collection Chip Widget

- [ ] Crear `lib/shared/widgets/collection_chip.dart`:
  - Chip con emoji/icono, nombre, color
  - Tap → filtra por colección

## 5.7 Bottom Navigation Bar

- [ ] Crear `lib/shared/widgets/bottom_nav_bar.dart`:
  - 4 tabs: Home, Editor, Library, Settings
  - Indicador de tab activo con forge-orange
  - Iconos outlined (filled cuando activo)

## 5.8 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-5): Home, search, and collections`
