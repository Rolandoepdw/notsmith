---
title: Stitch Prompt — UI de Notsmith
description: Prompt para Google Stitch / gen UI para construir las pantallas de Notsmith
agent: stitch
---

# 09 — Stitch Prompt: UI de Notsmith

## Instrucciones para Stitch

Construye las pantallas de la aplicación **Notsmith** siguiendo estas especificaciones exactas.

### Contexto

Notsmith es una app mobile Flutter para crear y leer lecciones interactivas en Markdown. Estilo oscuro, limpio, con animaciones fluidas. Logo: yunque estilizado con destello de forza y una pluma escribiendo sobre él.

### Design System

**Colores:**
- Background primario: `#0D0D0D` (negro suave)
- Background secundario: `#1A1A1A` (cards, surfaces)
- Background terciario: `#252525` (inputs, dividers)
- Acento primario: `#E8754A` (naranja forja — calor, creación)
- Acento secundario: `#4AE88B` (verde éxito — respuesta correcta)
- Error: `#E84A4A` (rojo — respuesta incorrecta)
- Texto primario: `#F5F5F5` (blanco suave)
- Texto secundario: `#9E9E9E` (gris medio)
- Texto terciario: `#616161` (gris oscuro)

**Tipografía:**
- Títulos: `Inter Bold` o `SF Pro Display Bold`
- Cuerpo: `Inter Regular` o `SF Pro Text`
- Monospace (editor, mermaid): `JetBrains Mono`

**Espaciado:**
- Base unit: 8px
- Padding pantalla: 16px
- Gap entre cards: 12px
- Border radius cards: 12px
- Border radius buttons/inputs: 8px

**Iconografía:**
- Estilo: Outlined (lucide/phosphor style)
- Tamaño estándar: 24px
- Tamaño pequeño (toolbar): 20px

### Pantallas a Construir

#### 1. Home Page

Fondo `#0D0D0D`. Top app bar con el logo "🔨 Notsmith" a la izquierda y dos iconos a la derecha: `[+]` (nueva lección, circular, fondo `#E8754A`) y `[📥]` (importar, outlined).

Debajo, lista de lecciones como cards (`#1A1A1A`, border-radius 12px, padding 16px). Cada card muestra:
- Icono 📖 a la izquierda
- Título de la lección (texto `#F5F5F5`, font-size 16px, semibold)
- Debajo del título, barra de progreso: track `#252525`, fill `#E8754A`, height 4px, border-radius 2px
- A la derecha del progreso, porcentaje en `#9E9E9E`, font-size 12px
- Si está completada (100%), mostrar badge "✅ Completada" en `#4AE88B`
- Si no tiene progreso, mostrar "Sin iniciar" en `#616161`

Al final de la lista, FAB (floating action button) con icono `+`, color `#E8754A`, forma circular estándar (56px), sombra sutil. Posición: bottom-right, margin 16px. **No usar FAB si ya hay un botón [+] en el top bar** — solo cuando la lista esté vacía.

Estado vacío (sin lecciones): Centro de la pantalla, icono grande yunque (64px, `#252525`), texto "Forja tu primera lección" (`#F5F5F5`, 20px, bold), subtítulo "Importa un archivo .nsmith o crea una nueva" (`#616161`, 14px), botón "Crear lección" (fondo `#E8754A`, texto blanco, border-radius 8px, padding 12px 24px).

#### 2. Lesson Reader Page

Top bar: flecha atrás `<-`, título de lección centrado, icono menú `⋮` derecha.

Contenido scrollable. Render markdown estilizado:
- H1: `#F5F5F5`, 28px, bold, margin-bottom 16px
- H2: `#F5F5F5`, 22px, bold, margin-top 24px, margin-bottom 12px
- Párrafo: `#C0C0C0`, 16px, line-height 1.6
- Código inline: fondo `#252525`, texto `#E8754A`, font-family monospace, padding 2px 6px, border-radius 4px
- Lista: bullet `#E8754A`, texto `#C0C0C0`

**Componente Pregunta (Multiple Choice):**
Card `#1A1A1A`, border-radius 12px, padding 16px, borde 1px `#252525`. Header: icono `❓` + "Pregunta" label (`#9E9E9E`, 12px, uppercase, letter-spacing 1px). Enunciado (`#F5F5F5`, 16px, semibold, margin-top 8px). Opciones como radio buttons customizados: cada opción es un container `#252525`, border-radius 8px, padding 12px, margin 6px 0, con indicador circular vacío a la izquierda (`#616161`). Al seleccionar: borde `#E8754A`, indicador circular filled `#E8754A`. Texto de opción: `#C0C0C0`, al seleccionar: `#F5F5F5`.

Tras responder, feedback:
- Correcto: card borde `#4AE88B`, icono `✅` grande animado (scale-up), "¡Correcto!" en `#4AE88B`, explicación en `#C0C0C0` debajo
- Incorrecto: card borde `#E84A4A` + shake animation horizontal, icono `❌`, "Incorrecto" en `#E84A4A`, explicación en `#C0C0C0`

**Componente True/False:**
Similar a multiple choice pero solo dos botones lado a lado: `[Verdadero]` y `[Falso]`. Estilo toggle: fondo `#252525`, border-radius 8px, seleccionado: fondo `#4AE88B` (Verdadero) o `#E84A4A` (Falso) con texto blanco.

**Componente Mermaid:**
Container `#1A1A1A`, border-radius 12px. Header: label "📊 Diagrama" (`#9E9E9E`, 12px). Área del diagrama con fondo `#0D0D0D`, border-radius 8px. El diagrama usa tema dark de Mermaid. Botones de zoom `[+]` `[-]` en esquina inferior derecha.

**Componente Imagen:**
Imagen centrada, border-radius 8px, max-width 100%. Caption debajo: `#9E9E9E`, 12px, italic, centrado.

**Componente Audio:**
Player custom: fondo `#1A1A1A`, border-radius 28px, padding 8px 16px. Botón play/pause circular (`#E8754A`, 40px), barra de progreso (`#252525` track, `#E8754A` fill) al lado, tiempo transcurrido / total (`#9E9E9E`, 12px, monospace).

**Barra de progreso global:**
Fija en la parte inferior (bottom bar, `#1A1A1A`, borde superior 1px `#252525`). Barra de progreso: track `#252525`, fill `#E8754A`, height 4px. Texto "3 de 5 preguntas" (`#9E9E9E`, 12px) a la izquierda de la barra.

**Pantalla de completado:**
Overlay centrado. Badge grande "🎉" (72px). Texto "¡Lección Completada!" (`#F5F5F5`, 24px, bold). Subtítulo con score: "5/5 correctas" (`#4AE88B`, 18px). Botón "Volver al inicio" (`#E8754A`, border-radius 8px).

#### 3. Editor Page

Top bar: flecha atrás, "Editor" centrado, iconos derecha: `[👁]` (toggle preview), `[💾]` (guardar), `[⋮]` (más opciones).

**Toolbar de formato:**
Scroll horizontal. Botones: `[B]` bold, `[I]` italic, `[H1]`, `[H2]`, `[•]` lista, `[1.]` lista numérica, `[❝]` quote. Separador vertical. Botones de componentes: `[❓]` pregunta, `[📊]` mermaid, `[🖼]` imagen, `[🔊]` audio. Separador. `[🤖]` IA. Todos los botones: iconos outlined 24px, color `#9E9E9E`, activo: `#E8754A`. Fondo toolbar: `#1A1A1A`.

**Área de edición:**
Fondo `#0D0D0D`. Texto `#F5F5F5`, font-size 16px, line-height 1.6. Placeholder "Empieza a escribir tu lección..." (`#616161`). Los shortcodes `{{question:q1}}` se muestran como chips inline: fondo `#E8754A` con 20% opacity, texto `#E8754A`, border-radius 4px, padding 2px 6px, font-family monospace, font-size 12px.

**Modo preview:**
Mismo render que Lesson Reader pero sin interactividad (las preguntas se muestran como placeholders). Transición crossfade 300ms entre editor y preview.

**Indicador de guardado:**
Esquina inferior izquierda. "Guardado ✓" en `#4AE88B` con fade in/out. "Guardando..." en `#9E9E9E` con spinner.

#### 4. Modal Editor de Pregunta

Bottom sheet, fondo `#1A1A1A`, border-radius top 16px. Handle indicator arriba (40px × 4px, `#252525`, border-radius 2px).

Título "Nueva Pregunta" (`#F5F5F5`, 18px, bold). Botón cerrar `✕` derecha.

Dropdown tipo: "Multiple Choice" / "True/False" — fondo `#252525`, border-radius 8px, texto `#F5F5F5`.

Campo enunciado: label "Enunciado" (`#9E9E9E`, 12px, uppercase), input fondo `#252525`, border-radius 8px, texto `#F5F5F5`, padding 12px.

Opciones (multiple choice): label "Opciones" (`#9E9E9E`, 12px). Cada opción: input `#252525` + radio button circular a la derecha para marcar correcta. Botón "+ Añadir opción" outlined (`#E8754A` border, texto `#E8754A`).

Explicaciones: dos campos textarea. "Si es correcta" (borde `#4AE88B` sutil), "Si es incorrecta" (borde `#E84A4A` sutil).

Botones: [Cancelar] (texto `#9E9E9E`, outlined) y [Guardar] (fondo `#E8754A`, texto blanco). Alineados a la derecha.

#### 5. Modal Editor Mermaid

Bottom sheet similar. Campo de código: fondo `#0D0D0D`, texto `#F5F5F5`, font-family monospace, border-radius 8px, padding 12px, min-height 120px.

Preview: label "Preview" (`#9E9E9E`, 12px), área `#0D0D0D`, border-radius 8px, min-height 150px. Render mermaid en tiempo real.

#### 6. Panel IA

Se desliza desde abajo (slide up, spring animation). Fondo `#1A1A1A`, border-radius top 16px, height 50% de pantalla.

Header: "🤖 Notsmith AI" (`#F5F5F5`, 16px, bold). Handle indicator.

Input de texto: fondo `#252525`, border-radius 24px, padding 12px 16px, placeholder "Pregúntale a la IA..." (`#616161`), texto `#F5F5F5`. Botón enviar circular `#E8754A` a la derecha del input.

Botones de acceso rápido (chips horizontales, scroll):
- "Generar preguntas" — fondo `#E8754A` 20% opacity, texto `#E8754A`, border-radius 16px
- "Mejorar contenido" — mismo estilo
- "Añadir diagrama" — mismo estilo
- "Revisar calidad" — mismo estilo

Área de respuesta: fondo `#0D0D0D`, border-radius 8px, padding 12px. Texto de IA aparece con typewriter effect. Al terminar, botones: [Aplicar] (`#4AE88B`) y [Descartar] (`#E84A4A`).

Historial (colapsable): "Historial de cambios" (`#9E9E9E`, 12px, uppercase). Lista de snapshots: cada item muestra prompt original + timestamp + botón "Restaurar" (`#E8754A`).

#### 7. Splash Screen

Fondo `#0D0D0D`. Centro: logo yunque (80px, color `#E8754A`). Animación: destello (flash blanco) → martillo golpea (impacto) → brillo se expande → logo aparece con scale-up. Texto "Notsmith" debajo (`#F5F5F5`, 28px, bold, letter-spacing 2px). Tagline "Forja tus lecciones" (`#616161`, 14px). Duración total: 2.5 segundos. Transición fade al Home.

### Animaciones Requeridas

Todas las animaciones deben implementarse:

1. **Transiciones de página:** Slide desde derecha + fade (300ms, easeOutCubic)
2. **Lista de lecciones:** Staggered slide-up + fade (50ms delay entre items)
3. **Cards:** Hover/press scale 0.98 (100ms)
4. **Feedback correcto:** Scale-up del card (300ms, elasticOut) + checkmark animado
5. **Feedback incorrecto:** Shake horizontal (500ms) + flash rojo
6. **Barra de progreso:** Animated width (300ms, easeOut)
7. **Modales:** Slide up desde abajo (spring, 400ms)
8. **Panel IA:** Slide up con spring (400ms)
9. **Shortcode insertion:** Scale bounce (200ms, bounceOut)
10. **Guardado:** "Guardado ✓" fade in → 2s hold → fade out
11. **Splash:** Secuencia de animación del logo (2.5s total)
12. **Respuesta IA:** Typewriter effect (20ms por carácter)
13. **Rollback timeline:** Nodos se iluminan con pulse al restaurar

### Notas Importantes

- Todo el diseño es **dark mode only** — no implementar light mode
- Los colores de acento (`#E8754A`) deben usarse con moderación — solo para CTAs, progreso, y elementos interactivos
- Mantener contraste WCAG AA mínimo en todo texto
- Los iconos deben ser outlined (no filled) excepto cuando estén activos/seleccionados
- Las animaciones deben ser fluidas (60fps) — evitar jank
- No usar Material Design default — todo es custom dark theme



