---
title: Feature — Asistente IA
description: IA integrada en el editor con sugerencias y rollback
---

# 06 — Feature: Asistente IA

## Responsabilidades

- Sugerir mejoras al contenido MD existente
- Generar preguntas automáticamente a partir del texto
- Aplicar cambios que se reflejan en tiempo real en el editor
- Sistema de rollback para deshacer cambios de la IA

## Pantalla — Panel IA

El panel IA se desliza desde el lateral inferior del editor:

```
┌──────────────────────────────────┐
│  Editor                    [🤖]  │
├──────────────────────────────────┤
│                                  │
│  Contenido del editor...        │
│                                  │
├──────────────────────────────────┤
│  🤖 Notsmith AI                 │
│  ┌────────────────────────────┐  │
│  │ Escribe tu solicitud...    │  │
│  │                            │  │
│  └────────────────────────────┘  │
│  [Generar preguntas] [Mejorar]   │
│                                  │
│  ── Historial ────────────────   │
│  ┌────────────────────────────┐  │
│  │ 🔄 "Generar 3 preguntas"   │  │
│  │    3 preguntas añadidas    │  │
│  │    [Aplicar] [Descartar]   │  │
│  ├────────────────────────────┤  │
│  │ 🔄 "Mejorar introducción"  │  │
│  │    Párrafo reescrito       │  │
│  │    [Aplicar] [Descartar]   │  │
│  └────────────────────────────┘  │
└──────────────────────────────────┘
```

## Flujo de Interacción

```
1. Usuario escribe prompt en el input del panel IA
2. App envía prompt + contenido actual a la API
3. IA retorna sugerencias/cambios
4. Se muestra preview del cambio con diff
5. Usuario elige: [Aplicar] o [Descartar]
6. Si aplica → cambio se refleja en el editor en tiempo real
7. Si descarta → vuelve al estado anterior
```

## Rollback System

Cada cambio de la IA genera un **snapshot** del estado del editor:

```dart
@freezed
class EditorSnapshot with _$EditorSnapshot {
  const factory EditorSnapshot({
    required String id,
    required String contentMd,
    required List<Question> questions,
    required DateTime timestamp,
    required String aiPrompt,  // qué pidió el usuario
    required String changeDescription,  // descripción del cambio
  }) = _EditorSnapshot;
}
```

### Historial de Rollback

```
┌──────────────────────────────────┐
│  ↩️ Historial de Cambios        │
├──────────────────────────────────┤
│                                  │
│  ○ Estado actual                 │
│  │                               │
│  ├─ 🔄 "Generar 3 preguntas"    │
│  │  Hace 2 min · 3 preguntas    │
│  │  [Restaurar a este punto]    │
│  │                               │
│  ├─ 🔄 "Mejorar introducción"   │
│  │  Hace 5 min · 1 cambio       │
│  │  [Restaurar a este punto]    │
│  │                               │
│  ├─ 🔄 "Añadir diagrama flujo"  │
│  │  Hace 8 min · 1 mermaid      │
│  │  [Restaurar a este punto]    │
│  │                               │
│  └─ ○ Estado inicial (vacío)    │
│                                  │
└──────────────────────────────────┘
```

- Máximo **20 snapshots** en memoria (mientras el editor está abierto)
- Al guardar → snapshots se limpian
- Al cerrar sin guardar → opción de guardar borrador con snapshots

## Integración API

La IA se comunica vía API REST (no MCP — es mobile):

```dart
class AiApiService {
  final Dio _dio;

  Future<AiResponse> sendPrompt({
    required String prompt,
    required String currentContent,
    required List<Question> currentQuestions,
  }) async {
    final response = await _dio.post('/ai/assist', data: {
      'prompt': prompt,
      'content_md': currentContent,
      'questions': currentQuestions.map((q) => q.toJson()).toList(),
    });
    return AiResponse.fromJson(response.data);
  }
}
```

### Respuesta de la IA

```dart
@freezed
class AiResponse with _$AiResponse {
  const factory AiResponse({
    required String changeDescription,
    String? newContentMd,           // contenido modificado
    List<QuestionDto>? newQuestions, // preguntas nuevas
    Map<String, String>? newMermaidCharts,
  }) = _AiResponse;
}
```

## Prompts Predefinidos

Botones de acceso rápido para acciones comunes:

| Botón | Acción |
|---|---|
| `[Generar preguntas]` | Analiza el texto y genera 3-5 preguntas relevantes |
| `[Mejorar contenido]` | Sugiere mejoras de redacción y claridad |
| `[Añadir diagrama]` | Sugiere un diagrama mermaid apropiado para el contenido |
| `[Revisar calidad]` | Evalúa coherencia pedagógica y sugiere mejoras |

## Consideraciones

- **Offline first:** Si no hay conexión, el panel IA muestra mensaje "Sin conexión" con opción de reintentar
- **Rate limiting:** Máximo 1 request cada 5 segundos
- **Contexto:** Siempre se envía el contenido completo actual + preguntas para que la IA tenga contexto
- **Proveedores:** OpenRouter, DeepSeek, Google Gemini y OpenCode Go, configurables desde Ajustes
- **Modelo:** Se elige por proveedor, se restaura al iniciar y se valida antes de enviar la petición
