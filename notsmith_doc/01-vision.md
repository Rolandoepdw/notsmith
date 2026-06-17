---
title: Visión del Proyecto
description: Qué es Notsmith, por qué existe y hacia dónde va
---

# 01 — Visión del Proyecto

## ¿Qué es Notsmith?

Notsmith es una aplicación mobile que permite **crear, editar, importar y leer lecciones interactivas** en formato Markdown con componentes incrustados.

No es un LMS. No es un CMS. Es una **herramienta de autor** — como un herrero forja metal, un profesor forja lecciones.

## ¿Por qué existe?

Los profesores tienen dos problemas:

1. **Crear contenido interactivo es difícil.** Requiere herramientas técnicas, plataformas complejas, o depender de desarrolladores.
2. **Compartir contenido es fragmentado.** PDFs, links, archivos sueltos — nada empaquetado, nada portable.

Notsmith resuelve ambos: un editor simple que produce un **archivo único `.nsmith`** que contiene todo — texto, preguntas, diagramas, audio, imágenes. Un archivo que se comparte, se abre, se lee. Sin servidor, sin login, sin fricción.

## Principios

- **Offline first.** Sin internet, la app funciona 100%.
- **Portable.** Una lección es un archivo. Se manda por WhatsApp, se guarda en Drive, se pasa por USB.
- **Simple.** Si sabes escribir en Markdown, sabes crear lecciones.
- **Interactivo.** Preguntas con feedback inmediato, diagramas, audio — no es un PDF disfrazado.
- **Bello.** Oscuro, limpio, animado. Cada interacción tiene vida.

## Público objetivo

- **Primario:** Profesores que quieren crear contenido interactivo sin conocimientos técnicos.
- **Secundario:** Estudiantes que consumen las lecciones (lector integrado).
- **Terciario:** Creadores de contenido educativo, tutores, formadores corporativos.

## Roadmap

### MVP (v1.0)
- [[04-lessons]] — CRUD de lecciones, lectura interactiva, progreso
- [[05-editor]] — Editor MD con componentes, preview, guardado
- [[06-ai-assistant]] — IA integrada en editor con rollback
- [[07-import-export]] — Importar/exportar `.nsmith`
- [[08-animaciones]] — Sistema de animaciones

### Post-MVP (v2.0)
- Sincronización opcional entre dispositivos (sin servidor propio — vía archivos `.nsmith`)
- Más tipos de preguntas (fill-in-the-blank, matching, ordenar)
- Plantillas de lecciones
- Estadísticas de respuestas por lección
- Modo presentación (proyector/tablet)

### Exploratorio (v3.0+)
- Colaboración en tiempo real
- Marketplace de lecciones
- Integración con LMS existentes (LTI)

## Navegación

- [[02-arquitectura]] — Clean Architecture, capas, DI, DB
- [[03-formato-nsmith]] — Especificación del formato `.nsmith`
- [[04-lessons]] — Feature: lecciones
- [[05-editor]] — Feature: editor
- [[06-ai-assistant]] — Feature: asistente IA
- [[07-import-export]] — Feature: import/export
- [[08-animaciones]] — Sistema de animaciones
- [[09-stitch-prompt]] — Prompt para Stitch (UI generation)
