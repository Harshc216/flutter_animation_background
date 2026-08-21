import 'dart:math';
import 'package:flutter/material.dart';

/// A radial pulse background animation that renders smooth concentric expanding pulse waves.
class PulseBackground extends StatefulWidget {
  /// Main color of the pulse rings and glow.
  final Color pulseColor;

  /// Number of active concentric pulse waves.
  final int pulseCount;

  /// Duration for a single pulse wave expansion cycle.
  final Duration duration;

  /// Starting radius of the pulse wave at center.
  final double minRadius;

  /// Maximum expansion radius. If null, automatically scales to screen diagonal bounds.
  final double? maxRadius;

  /// Line width of the pulse stroke rings.
  final double lineWidth;

  /// Whether to render a soft radial gradient glow with the pulse rings.
  final bool glowStyle;

  /// Background color underneath the pulse animation.
  final Color backgroundColor;

  /// Speed multiplier for the pulse animation.
  final double speed;

  /// Optional widget centered over the origin of the pulse animation.
  final Widget? child;

  const PulseBackground({
    super.key,
    this.pulseColor = const Color(0xFF3B82F6),
    this.pulseCount = 5,
    this.duration = const Duration(seconds: 4),
    this.minRadius = 0.0,
    this.maxRadius,
    this.lineWidth = 2.5,
    this.glowStyle = true,
    this.backgroundColor = const Color(0xFF0F172A),
    this.speed = 1.0,
    this.child,
  });

  @override
  State<PulseBackground> createState() => _PulseBackgroundState();
}

class _PulseBackgroundState extends State<PulseBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: (widget.duration.inMilliseconds / widget.speed).round(),
      ),
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant PulseBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration || oldWidget.speed != widget.speed) {
      _controller.duration = Duration(
        milliseconds: (widget.duration.inMilliseconds / widget.speed).round(),
      );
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
    return SizedBox.expand(
      child: Container(
        color: widget.backgroundColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: _PulsePainter(
                      pulseColor: widget.pulseColor,
                      pulseCount: widget.pulseCount,
                      minRadius: widget.minRadius,
                      maxRadius: widget.maxRadius,
                      lineWidth: widget.lineWidth,
                      glowStyle: widget.glowStyle,
                      time: _controller.value,
                    ),
                    size: Size.infinite,
                  );
                },
              ),
            ),
            if (widget.child != null) widget.child!,
          ],
        ),
      ),
    );
  }
}

class _PulsePainter extends CustomPainter {
  final Color pulseColor;
  final int pulseCount;
  final double minRadius;
  final double? maxRadius;
  final double lineWidth;
  final bool glowStyle;
  final double time;

  const _PulsePainter({
    required this.pulseColor,
    required this.pulseCount,
    required this.minRadius,
    required this.maxRadius,
    required this.lineWidth,
    required this.glowStyle,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0 || pulseCount <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final calculatedMaxRadius = maxRadius ??
        (max(size.width, size.height) * 1.25);

    for (int i = 0; i < pulseCount; i++) {
      final offsetProgress = (time + (i / pulseCount)) % 1.0;
      final curveProgress = Curves.easeOutQuad.transform(offsetProgress);

      final currentRadius =
          minRadius + (calculatedMaxRadius - minRadius) * curveProgress;
      
      // Maintain vibrant visibility across full screen expansion before fading out
      final opacity = (1.0 - pow(curveProgress, 1.6)).toDouble().clamp(0.0, 1.0);
      final alphaColor = pulseColor.withValues(alpha: opacity * 0.85);

      if (currentRadius <= 0) continue;

      // 1. Soft Radial Glow Fill
      if (glowStyle && opacity > 0.01) {
        final glowShader = RadialGradient(
          colors: [
            pulseColor.withValues(alpha: opacity * 0.35),
            pulseColor.withValues(alpha: opacity * 0.12),
            pulseColor.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.65, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: currentRadius));

        final glowPaint = Paint()
          ..shader = glowShader
          ..style = PaintingStyle.fill;

        canvas.drawCircle(center, currentRadius, glowPaint);
      }

      // 2. Expanding Stroke Ring
      final ringPaint = Paint()
        ..color = alphaColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = lineWidth * (1.0 - curveProgress * 0.2);

      canvas.drawCircle(center, currentRadius, ringPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _PulsePainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.pulseColor != pulseColor ||
        oldDelegate.pulseCount != pulseCount ||
        oldDelegate.minRadius != minRadius ||
        oldDelegate.maxRadius != maxRadius ||
        oldDelegate.lineWidth != lineWidth ||
        oldDelegate.glowStyle != glowStyle;
  }
}
