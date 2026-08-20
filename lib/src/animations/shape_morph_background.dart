import 'dart:math';

import 'package:flutter/material.dart';

class ShapeMorphBackground extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const ShapeMorphBackground({
    super.key,
    this.color = Colors.purple,
    this.size = 220,
    this.duration = const Duration(seconds: 4),
  });

  @override
  State<ShapeMorphBackground> createState() => _ShapeMorphBackgroundState();
}

class _ShapeMorphBackgroundState extends State<ShapeMorphBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            size: Size.square(widget.size),
            painter: _ShapeMorphPainter(
              progress: _controller.value,
              color: widget.color,
            ),
          );
        },
      ),
    );
  }
}

class _ShapeMorphPainter extends CustomPainter {
  final double progress;
  final Color color;

  const _ShapeMorphPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.7)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);

    final radius = size.width / 2;

    final path = Path();

    const points = 8;

    for (int i = 0; i < points; i++) {
      final angle = (2 * pi * i / points) - pi / 2;

      final variation = sin(progress * 2 * pi + i * 0.8);

      final currentRadius = radius * (0.65 + variation * 0.2);

      final point = Offset(
        center.dx + cos(angle) * currentRadius,
        center.dy + sin(angle) * currentRadius,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ShapeMorphPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
