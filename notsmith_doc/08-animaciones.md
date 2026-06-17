---
title: Sistema de Animaciones
description: Animaciones fluidas en toda la app
---

# 08 — Sistema de Animaciones

## Design System: Forge Industrial

El diseño de Notsmith sigue el sistema **Forge Industrial** — estética de herrería industrial. Oscuro, limpio, con bordes de 1px y la energía del fuego de forja.

### Paleta de colores (del diseño Stitch — Forge Industrial)

| Token | Hex | Uso |
|---|---|---|
| `forge-base` | `#0D0D0D` | Background principal |
| `forge-surface` | `#1A1A1A` | Cards, surfaces |
| `forge-interaction` | `#252525` | Inputs, dividers, hover states |
| `forge-orange` | `#E8754A` | Primary container, CTAs, progreso, acento |
| `forge-primary` | `#FFB59B` | Primary (tint del forge orange) |
| `forge-text` | `#F5F5F5` | Texto primario (on-surface) |
| `forge-muted` | `#9E9E9E` | Texto secundario |
| `forge-empty` | `#616161` | Texto terciario, estados vacíos |
| `forge-success` | `#41E185` | Verde éxito (respuesta correcta) |
| `forge-error` | `#FFB4AB` | Rojo error (respuesta incorrecta) |
| `forge-outline` | `#A58B83` | Bordes de inputs |
| `forge-outline-variant` | `#57423B` | Bordes sutiles |

### Tipografía

| Token | Font | Size | Weight | Letter-spacing |
|---|---|---|---|---|
| `display` | Geist | 32px | 700 | -0.02em |
| `headline-lg` | Geist | 24px | 700 | 0.02em |
| `headline-md` | Geist | 20px | 600 | 0.01em |
| `body-lg` | Inter | 16px | 400 | 0 |
| `body-md` | Inter | 14px | 400 | 0 |
| `label-sm` | Geist | 12px | 600 | 0.08em |
| `code-block` | JetBrains Mono | 14px | 400 | 0 |

> **Nota:** Geist se usa para headings y labels (estructura), Inter para body text (legibilidad), JetBrains Mono para código.

### Bordes y radios

- **Borde estándar:** 1px solid `#252525` (forge-interaction)
- **Radio small:** 0.25rem (4px)
- **Radio medium:** 0.5rem (8px)
- **Radio large:** 0.75rem (12px)
- **Radio full:** 9999px (pills, FAB)

### Espaciado

- **Base unit:** 4px
- **Screen padding:** 16px
- **Card gap:** 12px
- **Section gap:** 24px
- **Component padding:** 16px horizontal, 12px vertical

## Filosofía

> Cada interacción tiene feedback visual. Nada aparece de la nada, nada desaparece sin más.

La app debe sentirse **viva** — cada transición, cada acción del usuario, cada cambio de estado se comunica con movimiento.

## Principios

1. **Propósito:** Cada animación comunica algo (jerarquía, causalidad, estado)
2. **Velocidad:** Rápida pero perceptible (200-400ms para UI, 500-800ms para transiciones de página)
3. **Easing:** `Curves.easeOut` para entradas, `Curves.easeIn` para salidas, `Curves.easeInOut` para transiciones
4. **Consistencia:** Mismo patrón para mismas acciones en toda la app
5. **Industrial:** Las animaciones deben sentirse mecánicas, precisas — no orgánicas ni elásticas

## Animaciones por Componente

### Navegación entre páginas

```dart
// Transición personalizada: slide desde la derecha + fade
class SlidePageTransition extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      )),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }
}
```

### Lista de lecciones (Home)

Staggered animation al cargar la lista. Cada card entra con slide-up + fade, delay de 50ms entre items.

- Cards entran con **slide up + fade** escalonado (50ms entre cada una)
- Al eliminar: **slide right + fade out**
- Pull-to-refresh con indicador custom (yunque con destello)

### Lesson Reader

- **Feedback de respuesta correcta:** Scale up del card + checkmark animado + confetti sutil
- **Feedback de respuesta incorrecta:** Shake horizontal + color rojo temporal
- **Progreso:** Barra animada con `AnimatedProgressBar` (easeOut, 300ms)
- **Pantalla de completado:** Celebración con partículas + escala del badge "Completada"

### Editor

- **Toolbar:** Aparece/desaparece con slide up + fade
- **Modales:** Bottom sheet con spring animation
- **Preview toggle:** Crossfade entre editor y preview (300ms)
- **Autoguardado:** Indicador "Guardado ✓" fade in → 2s → fade out
- **Inserción de shortcode:** El shortcode aparece con scale bounce en el editor

### Panel IA

- **Abrir/cerrar:** Slide up desde abajo con spring
- **Respuesta de IA:** Typewriter effect para el texto de respuesta
- **Aplicar cambio:** Diff highlight — lo nuevo brilla brevemente (glow animation)
- **Rollback:** Timeline con nodos que se iluminan al hacer hover/tap

### Logo y Splash

- **Splash screen:** Logo del yunque con animación de forja (destello → martillo golpe → brillo)
- **Loading states:** Versión mini del logo animada (pulso o rotación sutil)

## Implementación

### Widgets de animación reutilizables

```dart
// core/widgets/animated_slide_offset.dart
class AnimatedSlideOffset extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(
            offset.dx * (1 - value),
            offset.dy * (1 - value),
          ),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
```

### Constantes de animación

```dart
// core/constants/animation_constants.dart
class AnimationConstants {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration pageTransition = Duration(milliseconds: 400);

  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve easeIn = Curves.easeInCubic;
  static const Curve spring = Curves.elasticOut;
  static const Curve bounce = Curves.bounceOut;
}
```

## Rendimiento

- Usar `AnimatedBuilder` / `TweenAnimationBuilder` en vez de `AnimationController` manual cuando sea posible
- Evitar animaciones en widgets que se reconstruyen frecuentemente
- `RepaintBoundary` alrededor de widgets animados complejos
- Limitar partículas/confetti a máximo 20 elementos
