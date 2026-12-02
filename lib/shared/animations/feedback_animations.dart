import 'package:flutter/material.dart';

/// Feedback de respuesta correcta: scale-up + checkmark + green flash
class CorrectAnswerFeedback extends StatefulWidget {
  final Widget child;
  final VoidCallback? onComplete;

  const CorrectAnswerFeedback({
    super.key,
    required this.child,
    this.onComplete,
  });

  @override
  State<CorrectAnswerFeedback> createState() => _CorrectAnswerFeedbackState();
}

class _CorrectAnswerFeedbackState extends State<CorrectAnswerFeedback>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _scale = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.3)),
    );
    _controller.forward().then((_) => widget.onComplete?.call());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scale.value,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFFE8754A).withValues(alpha: _opacity.value),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Feedback de respuesta incorrecta: shake + red flash
class IncorrectAnswerFeedback extends StatefulWidget {
  final Widget child;
  final VoidCallback? onComplete;

  const IncorrectAnswerFeedback({
    super.key,
    required this.child,
    this.onComplete,
  });

  @override
  State<IncorrectAnswerFeedback> createState() => _IncorrectAnswerFeedbackState();
}

class _IncorrectAnswerFeedbackState extends State<IncorrectAnswerFeedback>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shake;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shake = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward().then((_) => widget.onComplete?.call());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset = _shake.value * 10 * (1 - _shake.value);
        return Transform.translate(
          offset: Offset(offset * (1 - _controller.value), 0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Color(0xFFFFB59B).withValues(alpha: 1 - _controller.value),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Barra de progreso animada
class AnimatedProgressBar extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final Duration duration;
  final Color? color;
  final Color? backgroundColor;
  final double height;

  const AnimatedProgressBar({
    super.key,
    required this.value,
    this.duration = const Duration(milliseconds: 300),
    this.color,
    this.backgroundColor,
    this.height = 4,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: value),
        duration: duration,
        curve: Curves.easeOut,
        builder: (context, animatedValue, child) {
          return LinearProgressIndicator(
            value: animatedValue,
            backgroundColor: backgroundColor ?? const Color(0xFF2E2E2E),
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? const Color(0xFFE8754A),
            ),
            minHeight: height,
          );
        },
      ),
    );
  }
}
