---
title: Sistema de Animaciones
description: Animaciones fluidas en toda la app
---

# 08 — Sistema de Animaciones

## Filosofía

> Cada interacción tiene feedback visual. Nada aparece de la nada, nada desaparece sin más.

La app debe sentirse **viva** — cada transición, cada acción del usuario, cada cambio de estado se comunica con movimiento.

## Principios

1. **Propósito:** Cada animación comunica algo (jerarquía, causalidad, estado)
2. **Velocidad:** Rápida pero perceptible (200-400ms para UI, 500-800ms para transiciones de página)
3. **Easing:** `Curves.easeOut` para entradas, `Curves.easeIn` para salidas, `Curves.easeInOut` para transiciones
4. **Consistencia:** Mismo patrón para mismas acciones en toda la app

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

```dart
// Staggered animation al cargar la lista
ListView.builder(
  itemBuilder: (_, i) => AnimatedSlideOffset(
    delay: Duration(milliseconds: i * 50), // stagger
    child: LessonCard(lesson: lessons[i]),
  ),
);
```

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

// core/widgets/animated_feedback.dart
class CorrectAnswerFeedback extends StatefulWidget {
  // Scale + checkmark + color green flash
}

class IncorrectAnswerFeedback extends StatefulWidget {
  // Shake + color red flash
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
