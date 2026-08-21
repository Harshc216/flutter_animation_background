import 'dart:math';
import 'package:flutter/material.dart';

/// Animation style types for [AnimatedBorder].
enum BorderAnimationType {
  /// Continuously rotates the gradient along the border path.
  rotating,

  /// Softly pulsates the border opacity and glow intensity.
  pulsing,

  /// Moves a gleaming shimmer sweep across the border.
  shimmer,
}

/// A widget that wraps any [child] with an animated gradient border and optional outer glow.
class AnimatedBorder extends StatefulWidget {
  /// The inner widget wrapped by the animated border.
  final Widget child;

  /// Colors used for the border gradient.
  final List<Color> gradientColors;

  /// Thickness of the animated border line.
  final double borderThickness;

  /// Corner radius of the border.
  final BorderRadius borderRadius;

  /// Outer ambient blur glow spread radius (set to 0.0 for a sharp border).
  final double glowRadius;

  /// Duration of a full animation cycle.
  final Duration duration;

  /// The animation effect type ([BorderAnimationType.rotating], [BorderAnimationType.pulsing], [BorderAnimationType.shimmer]).
  final BorderAnimationType animationType;

  /// Optional background fill color inside the border.
  final Color? backgroundColor;

  /// Internal padding surrounding the child.
  final EdgeInsetsGeometry padding;

  const AnimatedBorder({
    super.key,
    required this.child,
    this.gradientColors = const [
      Color(0xFF06B6D4), // Cyan
      Color(0xFF8B5CF6), // Purple
      Color(0xFFEC4899), // Pink
      Color(0xFF06B6D4), // Cyan (closing cycle)
    ],
    this.borderThickness = 3.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.glowRadius = 8.0,
    this.duration = const Duration(seconds: 3),
    this.animationType = BorderAnimationType.rotating,
    this.backgroundColor,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<AnimatedBorder> createState() => _AnimatedBorderState();
}

class _AnimatedBorderState extends State<AnimatedBorder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant AnimatedBorder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
      if (_controller.isAnimating) {
        _controller.repeat();
      }
    }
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
        return CustomPaint(
          painter: _AnimatedBorderPainter(
            gradientColors: widget.gradientColors,
            borderThickness: widget.borderThickness,
            borderRadius: widget.borderRadius,
            glowRadius: widget.glowRadius,
            animationType: widget.animationType,
            backgroundColor: widget.backgroundColor,
            progress: _controller.value,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor,
              borderRadius: widget.borderRadius,
            ),
            padding: widget.padding,
            child: widget.child,
          ),
        );
      },
    );
  }
}

class _AnimatedBorderPainter extends CustomPainter {
  final List<Color> gradientColors;
  final double borderThickness;
  final BorderRadius borderRadius;
  final double glowRadius;
  final BorderAnimationType animationType;
  final Color? backgroundColor;
  final double progress;

  const _AnimatedBorderPainter({
    required this.gradientColors,
    required this.borderThickness,
    required this.borderRadius,
    required this.glowRadius,
    required this.animationType,
    required this.backgroundColor,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0 || borderThickness <= 0) return;

    final rect = Offset.zero & size;
    final rrect = borderRadius.toRRect(rect);

    final colors = gradientColors.length >= 2
        ? gradientColors
        : [Colors.cyan, Colors.purple];

    Shader shader;
    double currentGlow = glowRadius;

    switch (animationType) {
      case BorderAnimationType.rotating:
        final rotationAngle = progress * 2 * pi;
        shader = SweepGradient(
          center: Alignment.center,
          startAngle: 0,
          endAngle: 2 * pi,
          colors: colors,
          transform: GradientRotation(rotationAngle),
        ).createShader(rect);
        break;

      case BorderAnimationType.pulsing:
        final pulseWave = (sin(progress * 2 * pi) + 1.0) / 2.0;
        final currentOpacity = 0.45 + 0.55 * pulseWave;
        currentGlow = glowRadius * (0.5 + 0.8 * pulseWave);
        shader = LinearGradient(
          colors: colors
              .map((c) => c.withValues(alpha: c.a * currentOpacity))
              .toList(),
        ).createShader(rect);
        break;

      case BorderAnimationType.shimmer:
        final shift = (progress * 3.0) - 1.0;
        shader = LinearGradient(
          begin: Alignment(shift - 1.0, -1.0),
          end: Alignment(shift + 1.0, 1.0),
          colors: [
            colors.first.withValues(alpha: 0.3),
            colors[(colors.length / 2).floor()],
            colors.last.withValues(alpha: 0.3),
          ],
        ).createShader(rect);
        break;
    }

    // 1. Draw Outer Glow (if glowRadius > 0)
    if (currentGlow > 0.01) {
      final glowPaint = Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderThickness + (currentGlow * 0.4)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, currentGlow);

      canvas.drawRRect(rrect, glowPaint);
    }

    // 2. Draw Sharp Border Line
    final borderPaint = Paint()
      ..shader = shader
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderThickness;

    canvas.drawRRect(rrect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _AnimatedBorderPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.borderThickness != borderThickness ||
        oldDelegate.borderRadius != borderRadius ||
        oldDelegate.glowRadius != glowRadius ||
        oldDelegate.animationType != animationType ||
        oldDelegate.gradientColors != gradientColors;
  }
}

/// Convenience aliases matching popular package naming standards
typedef ZoAnimatedGradientBorder = AnimatedBorder;
typedef AnimatedGradientBorder = AnimatedBorder;
