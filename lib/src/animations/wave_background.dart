import 'dart:math';

import 'package:flutter/material.dart';

class WaveBackground extends StatefulWidget {
  final Color color;
  final double amplitude;
  final double frequency;
  final double speed;

  const WaveBackground({
    super.key,
    this.color = Colors.blue,
    this.amplitude = 40,
    this.frequency = 1.5,
    this.speed = 1,
  });

  @override
  State<WaveBackground> createState() => _WaveBackgroundState();
}

class _WaveBackgroundState extends State<WaveBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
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
          painter: _WavePainter(
            color: widget.color,
            amplitude: widget.amplitude,
            frequency: widget.frequency,
            progress: _controller.value * widget.speed,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color color;
  final double amplitude;
  final double frequency;
  final double progress;

  const _WavePainter({
    required this.color,
    required this.amplitude,
    required this.frequency,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 2) {
      final normalizedX = x / size.width;

      final y =
          size.height * 0.65 +
          sin(normalizedX * frequency * 2 * pi + progress * 2 * pi) * amplitude;

      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
