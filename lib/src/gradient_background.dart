import 'package:flutter/material.dart';

class GradientBackground extends StatefulWidget {
  final List<Color> colors;
  final Duration duration;
  final Alignment begin;
  final Alignment end;

  const GradientBackground({
    super.key,
    this.colors = const [
      Colors.blue,
      Colors.purple,
      Colors.pink,
    ],
    this.duration = const Duration(seconds: 5),
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
  });

  @override
  State<GradientBackground> createState() =>
      _GradientBackgroundState();
}

class _GradientBackgroundState
    extends State<GradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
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
        final value = _controller.value;

        final shiftedColors = List<Color>.generate(
          widget.colors.length,
              (index) {
            final nextIndex =
                (index + 1) % widget.colors.length;

            return Color.lerp(
              widget.colors[index],
              widget.colors[nextIndex],
              value,
            ) ??
                widget.colors[index];
          },
        );

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: widget.begin,
              end: widget.end,
              colors: shiftedColors,
            ),
          ),
        );
      },
    );
  }
}