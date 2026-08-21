import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

/// A dynamic animated background that renders pulsating, drifting glowing light orbs
/// combined with a tactile procedural grain noise overlay.
class NoiseGlowBackground extends StatefulWidget {
  /// Colors used for the floating glowing orbs.
  final List<Color> glowColors;

  /// Background color underneath the glow layer.
  final Color backgroundColor;

  /// Intensity of the procedural noise grain (0.0 to 1.0).
  final double noiseIntensity;

  /// Speed multiplier for the orb drift animation.
  final double speed;

  /// Number of floating glow orbs.
  final int glowCount;

  const NoiseGlowBackground({
    super.key,
    this.glowColors = const [
      Color(0xFF6366F1), // Indigo
      Color(0xFFEC4899), // Magenta
      Color(0xFF06B6D4), // Cyan
      Color(0xFF8B5CF6), // Purple
    ],
    this.backgroundColor = const Color(0xFF070913),
    this.noiseIntensity = 0.15,
    this.speed = 1.0,
    this.glowCount = 4,
  });

  @override
  State<NoiseGlowBackground> createState() => _NoiseGlowBackgroundState();
}

class _NoiseGlowBackgroundState extends State<NoiseGlowBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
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
            painter: _NoiseGlowPainter(
              glowColors: widget.glowColors,
              noiseIntensity: widget.noiseIntensity,
              speed: widget.speed,
              glowCount: widget.glowCount,
              time: _controller.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _NoiseGlowPainter extends CustomPainter {
  final List<Color> glowColors;
  final double noiseIntensity;
  final double speed;
  final int glowCount;
  final double time;

  const _NoiseGlowPainter({
    required this.glowColors,
    required this.noiseIntensity,
    required this.speed,
    required this.glowCount,
    required this.time,
  });

  // Fast integer hash for pseudo-random grain generation
  double _pseudoRandom(int x, int y, int seed) {
    final n = x * 374761393 + y * 668265263 + seed * 15485863;
    final hashed = (n ^ (n >> 13)) * 1274126177;
    return ((hashed & 0x7FFFFFFF) % 1000) / 1000.0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    // 1. Draw Floating Glowing Orbs
    final colors = glowColors.isNotEmpty
        ? glowColors
        : const [Colors.indigo, Colors.purple];

    for (int i = 0; i < glowCount; i++) {
      final phase = i * (2 * pi / glowCount);
      final t = (time * speed * 2 * pi) + phase;

      // Smooth Lissajous curves for drifting movement
      final x = size.width * (0.5 + 0.35 * sin(t * 0.7 + i * 1.4));
      final y = size.height * (0.5 + 0.3 * cos(t * 0.5 + i * 2.1));
      
      final minDimension = min(size.width, size.height);
      final radius = minDimension * (0.4 + 0.12 * sin(t * 1.1 + i));

      final orbColor = colors[i % colors.length];

      final glowShader = RadialGradient(
        colors: [
          orbColor.withValues(alpha: 0.55),
          orbColor.withValues(alpha: 0.22),
          orbColor.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      final orbPaint = Paint()
        ..shader = glowShader
        ..blendMode = BlendMode.plus;

      canvas.drawCircle(Offset(x, y), radius, orbPaint);
    }

    // 2. Draw Procedural Grain Noise Overlay
    if (noiseIntensity > 0.001) {
      final int seed = (time * 30).floor() % 16;
      final double clampedIntensity = noiseIntensity.clamp(0.0, 1.0);

      final List<Offset> whitePoints = [];
      final List<Offset> darkPoints = [];

      const double step = 6.0;
      for (double x = 0; x < size.width; x += step) {
        for (double y = 0; y < size.height; y += step) {
          final val = _pseudoRandom(x.toInt(), y.toInt(), seed);
          if (val > 0.82) {
            whitePoints.add(Offset(x, y));
          } else if (val < 0.18) {
            darkPoints.add(Offset(x, y));
          }
        }
      }

      if (whitePoints.isNotEmpty) {
        final whitePaint = Paint()
          ..color = Colors.white.withValues(alpha: clampedIntensity * 0.35)
          ..strokeWidth = 1.5
          ..strokeCap = StrokeCap.square;
        canvas.drawPoints(PointMode.points, whitePoints, whitePaint);
      }

      if (darkPoints.isNotEmpty) {
        final darkPaint = Paint()
          ..color = Colors.black.withValues(alpha: clampedIntensity * 0.45)
          ..strokeWidth = 1.5
          ..strokeCap = StrokeCap.square;
        canvas.drawPoints(PointMode.points, darkPoints, darkPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NoiseGlowPainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.noiseIntensity != noiseIntensity ||
        oldDelegate.speed != speed ||
        oldDelegate.glowCount != glowCount;
  }
}
