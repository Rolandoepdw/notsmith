---
title: Sección 8 — Animaciones y Polish
description: Sistema de animaciones transversal, splash screen, feedback visual
status: ready
---

# Tasks — Sección 8: Animaciones y Polish

## 8.1 Animated Slide Offset

- [ ] Crear `lib/shared/animations/animated_slide_offset.dart`:
  - Widget reutilizable con slide-up + fade
  - Parámetro `delay` para stagger
  - Parámetro `duration` y `curve`

## 8.2 Staggered List Animation

- [ ] Crear `lib/shared/animations/staggered_list.dart`:
  - ListView.builder con animación escalonada
  - Delay de 50ms entre items

## 8.3 Feedback Animations

- [ ] Crear `lib/shared/animations/feedback_animations.dart`:
  - `CorrectAnswerFeedback`: scale-up + checkmark + green flash
  - `IncorrectAnswerFeedback`: shake + red flash
  - `AnimatedProgressBar`: barra de progreso animada

## 8.4 Splash Screen

- [ ] Crear `lib/features/lessons/presentation/pages/splash_page.dart`:
  - Logo del yunque con animación de forja
  - Destello → martillo golpe → brillo → logo aparece
  - Duración: 2.5 segundos
  - Transición fade al Home

## 8.5 Page Transitions

- [ ] Crear `lib/shared/animations/page_transitions.dart`:
  - `SlidePageTransition`: slide desde derecha + fade
  - Configurar en GoRouter

## 8.6 Verificación

- [ ] `flutter analyze` — 0 errors
- [ ] Commit: `feat(section-8): Animations and polish`
