import 'package:flutter/material.dart';

/// Widget con animación de slide-up + fade
class AnimatedSlideOffset extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final Curve curve;

  const AnimatedSlideOffset({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
    this.offset = const Offset(0, 20),
    this.curve = Curves.easeOutCubic,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: curve,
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

/// ListView.builder con animación escalonada
class StaggeredListView extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Duration staggerDelay;
  final ScrollController? controller;
  final EdgeInsets? padding;

  const StaggeredListView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.staggerDelay = const Duration(milliseconds: 50),
    this.controller,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      padding: padding,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return AnimatedSlideOffset(
          delay: Duration(milliseconds: index * staggerDelay.inMilliseconds),
          child: itemBuilder(context, index),
        );
      },
    );
  }
}
