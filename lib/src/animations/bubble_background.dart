import 'dart:math';
import 'package:flutter/material.dart';

class BubbleBackground extends StatefulWidget {
  final int bubbleCount;
  final Color bubbleColor;
  final double minRadius;
  final double maxRadius;
  final double speed;
  final Color? backgroundColor;

  const BubbleBackground({
    super.key,
    this.bubbleCount = 25,
    this.bubbleColor = Colors.cyan,
    this.minRadius = 8,
    this.maxRadius = 32,
    this.speed = 0.6,
    this.backgroundColor = const Color(0xFF0F172A),
  });

  @override
  State<BubbleBackground> createState() => _BubbleBackgroundState();
}

class _BubbleBackgroundState extends State<BubbleBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Bubble> _bubbles;

  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    _bubbles = List.generate(
      widget.bubbleCount,
      (_) => _Bubble(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        radius: widget.minRadius +
            _random.nextDouble() * (widget.maxRadius - widget.minRadius),
        speed: 0.3 + _random.nextDouble() * widget.speed,
        wobbleFrequency: 1.0 + _random.nextDouble() * 2.0,
        wobbleAmount: 0.02 + _random.nextDouble() * 0.04,
        phaseOffset: _random.nextDouble() * 2 * pi,
        opacity: 0.25 + _random.nextDouble() * 0.45,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.backgroundColor,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _BubblePainter(
              bubbles: _bubbles,
              color: widget.bubbleColor,
              time: _controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Bubble {
  final double x;
  final double y;
  final double radius;
  final double speed;
  final double wobbleFrequency;
  final double wobbleAmount;
  final double phaseOffset;
  final double opacity;

  _Bubble({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.wobbleFrequency,
    required this.wobbleAmount,
    required this.phaseOffset,
    required this.opacity,
  });
}

class _BubblePainter extends CustomPainter {
  final List<_Bubble> bubbles;
  final Color color;
  final double time;

  const _BubblePainter({
    required this.bubbles,
    required this.color,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final bubble in bubbles) {
      // Calculate vertical position (floating upwards)
      final rawY = (bubble.y - time * bubble.speed) % 1.0;
      final yPos = (rawY < 0 ? rawY + 1.0 : rawY) * size.height;

      // Add gentle horizontal sinusoidal sway
      final wobble = sin(time * 2 * pi * bubble.wobbleFrequency + bubble.phaseOffset) *
          bubble.wobbleAmount;
      final xPos = (bubble.x + wobble).clamp(0.0, 1.0) * size.width;

      final center = Offset(xPos, yPos);

      // 1. Draw semi-transparent bubble fill
      final fillPaint = Paint()
        ..color = color.withValues(alpha: bubble.opacity * 0.3)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, bubble.radius, fillPaint);

      // 2. Draw crisp outer bubble border ring
      final strokePaint = Paint()
        ..color = color.withValues(alpha: bubble.opacity * 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(center, bubble.radius, strokePaint);

      // 3. Draw glossy reflection highlight arc
      final highlightPaint = Paint()
        ..color = Colors.white.withValues(alpha: bubble.opacity * 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;

      final highlightRect = Rect.fromCircle(
        center: center,
        radius: bubble.radius * 0.7,
      );

      // Top-left arc for realistic glass bubble shine
      canvas.drawArc(
        highlightRect,
        3.8, // Angle start (~top-left)
        0.9, // Sweep angle
        false,
        highlightPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BubblePainter oldDelegate) {
    return oldDelegate.time != time;
  }
}
