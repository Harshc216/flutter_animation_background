import 'package:flutter/material.dart';

import 'background_type.dart';
import 'animations/gradient_background.dart';
import 'animations/particle_background.dart';
import 'animations/wave_background.dart';
import 'animations/shape_morph_background.dart';

class AnimatedBackground extends StatelessWidget {
  final BackgroundType backgroundType;

  final List<Color> gradientColors;

  final Color particleColor;
  final int particleCount;

  final Color waveColor;
  final double waveAmplitude;
  final double waveFrequency;

  final Color shapeColor;
  final double shapeSize;

  const AnimatedBackground({
    super.key,
    required this.backgroundType,

    this.gradientColors = const [Colors.blue, Colors.purple, Colors.pink],

    this.particleColor = Colors.white,
    this.particleCount = 40,

    this.waveColor = Colors.blue,
    this.waveAmplitude = 40,
    this.waveFrequency = 1.5,

    this.shapeColor = Colors.purple,
    this.shapeSize = 220,
  });

  @override
  Widget build(BuildContext context) {
    switch (backgroundType) {
      case BackgroundType.gradient:
        return GradientBackground(colors: gradientColors);

      case BackgroundType.particles:
        return ParticleBackground(
          particleColor: particleColor,
          particleCount: particleCount,
        );

      case BackgroundType.waves:
        return WaveBackground(
          color: waveColor,
          amplitude: waveAmplitude,
          frequency: waveFrequency,
        );

      case BackgroundType.shapeMorph:
        return ShapeMorphBackground(color: shapeColor, size: shapeSize);
    }
  }
}
