import 'dart:math';
import 'package:flutter/material.dart';

class StarfieldBackground extends StatefulWidget {
  final int starCount;
  final Color starColor;
  final double speed;
  final Color? backgroundColor;

  const StarfieldBackground({
    super.key,
    this.starCount = 120,
    this.starColor = Colors.white,
    this.speed = 1.2,
    this.backgroundColor = const Color(0xFF030712),
  });

  @override
  State<StarfieldBackground> createState() => _StarfieldBackgroundState();
}

class _StarfieldBackgroundState extends State<StarfieldBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Star> _stars;

  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    _stars = List.generate(
      widget.starCount,
      (_) => _Star(
        x: (_random.nextDouble() - 0.5) * 2000,
        y: (_random.nextDouble() - 0.5) * 2000,
        z: _random.nextDouble() * 1000 + 1,
        twinklePhase: _random.nextDouble() * 2 * pi,
        twinkleSpeed: 1.5 + _random.nextDouble() * 3.0,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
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
            painter: _StarfieldPainter(
              stars: _stars,
              starColor: widget.starColor,
              speed: widget.speed,
              time: _controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Star {
  double x;
  double y;
  double z;
  final double twinklePhase;
  final double twinkleSpeed;

  _Star({
    required this.x,
    required this.y,
    required this.z,
    required this.twinklePhase,
    required this.twinkleSpeed,
  });
}

class _StarfieldPainter extends CustomPainter {
  final List<_Star> stars;
  final Color starColor;
  final double speed;
  final double time;

  const _StarfieldPainter({
    required this.stars,
    required this.starColor,
    required this.speed,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final maxZ = 1000.0;

    for (final star in stars) {
      // Advance Z perspective towards screen
      var currentZ = (star.z - time * speed * 250) % maxZ;
      if (currentZ <= 0) currentZ += maxZ;

      // Previous Z for motion trail
      final prevZ = currentZ + 12.0 * speed;

      // 3D Perspective Projection (Perspective divide)
      final k = size.width / currentZ;
      final px = star.x * k / 500 + centerX;
      final py = star.y * k / 500 + centerY;

      final prevK = size.width / prevZ;
      final prevPx = star.x * prevK / 500 + centerX;
      final prevPy = star.y * prevK / 500 + centerY;

      // Skip rendering if out of canvas bounds
      if (px < 0 || px > size.width || py < 0 || py > size.height) {
        continue;
      }

      // Dynamic size and opacity based on proximity (Z depth) & twinkle
      final depthFactor = (1.0 - (currentZ / maxZ)).clamp(0.0, 1.0);
      final twinkle = 0.6 + 0.4 * sin(time * 2 * pi * star.twinkleSpeed + star.twinklePhase);
      final opacity = (depthFactor * twinkle).clamp(0.15, 1.0);
      final radius = (1.0 + depthFactor * 3.5).clamp(0.8, 4.5);

      final paintColor = starColor.withValues(alpha: opacity);

      // 1. Draw Star Motion Streak Line
      if (depthFactor > 0.15) {
        final linePaint = Paint()
          ..color = paintColor.withValues(alpha: opacity * 0.4)
          ..strokeWidth = radius * 0.8
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(Offset(prevPx, prevPy), Offset(px, py), linePaint);
      }

      // 2. Draw Star Point
      final starPaint = Paint()
        ..color = paintColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(px, py), radius, starPaint);

      // 3. Glow aura for close bright stars
      if (depthFactor > 0.6) {
        final glowPaint = Paint()
          ..color = paintColor.withValues(alpha: opacity * 0.25)
          ..style = PaintingStyle.fill;
        canvas.drawCircle(Offset(px, py), radius * 2.2, glowPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) {
    return oldDelegate.time != time;
  }
}
