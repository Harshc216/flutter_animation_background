import 'package:flutter/material.dart';

class GridBackground extends StatefulWidget {
  final double gridSize;
  final double lineWidth;
  final Color gridColor;
  final double speed;
  final Color? backgroundColor;

  const GridBackground({
    super.key,
    this.gridSize = 40.0,
    this.lineWidth = 1.2,
    this.gridColor = Colors.cyan,
    this.speed = 1.0,
    this.backgroundColor = const Color(0xFF090D16),
  });

  @override
  State<GridBackground> createState() => _GridBackgroundState();
}

class _GridBackgroundState extends State<GridBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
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
            painter: _GridPainter(
              gridSize: widget.gridSize,
              lineWidth: widget.lineWidth,
              gridColor: widget.gridColor,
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

class _GridPainter extends CustomPainter {
  final double gridSize;
  final double lineWidth;
  final Color gridColor;
  final double speed;
  final double time;

  const _GridPainter({
    required this.gridSize,
    required this.lineWidth,
    required this.gridColor,
    required this.speed,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = gridColor.withValues(alpha: 0.25)
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    // Calculate dynamic scrolling offsets
    final offsetY = (time * speed * gridSize) % gridSize;
    final offsetX = (time * speed * gridSize * 0.5) % gridSize;

    // 1. Draw Horizontal Grid Lines
    for (double y = offsetY; y <= size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // 2. Draw Vertical Grid Lines
    for (double x = offsetX; x <= size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }

    // 3. Draw Glowing Intersection Dots
    for (double x = offsetX; x <= size.width; x += gridSize) {
      for (double y = offsetY; y <= size.height; y += gridSize) {
        canvas.drawCircle(Offset(x, y), lineWidth * 1.5, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) {
    return oldDelegate.time != time;
  }
}
