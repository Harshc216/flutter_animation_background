import 'package:flutter/material.dart';

import 'background_type.dart';
import 'animations/gradient_background.dart';
import 'animations/particle_background.dart';
import 'animations/wave_background.dart';
import 'animations/shape_morph_background.dart';
import 'animations/bubble_background.dart';
import 'animations/starfield_background.dart';
import 'animations/grid_background.dart';
import 'animations/noise_glow_background.dart';
import 'animations/pulse_background.dart';

class AnimatedBackground extends StatelessWidget {
  final BackgroundType backgroundType;

  final List<Color> gradientColors;

  final Color particleColor;
  final int particleCount;
  final Color? backgroundColor;

  final Color waveColor;
  final double waveAmplitude;
  final double waveFrequency;

  final Color shapeColor;
  final double shapeSize;

  final Color bubbleColor;
  final int bubbleCount;
  final double minBubbleRadius;
  final double maxBubbleRadius;

  final Color starColor;
  final int starCount;

  final Color gridColor;
  final double gridSize;
  final double gridLineWidth;

  final List<Color>? glowColors;
  final double noiseIntensity;

  final Color pulseColor;
  final int pulseCount;
  final double pulseLineWidth;
  final Widget? child;

  const AnimatedBackground({
    super.key,
    BackgroundType? backgroundType,
    BackgroundType? type,
    this.gradientColors = const [Colors.blue, Colors.purple, Colors.pink],
    Color? animationColor,
    Color? particleColor,
    this.particleCount = 40,
    this.backgroundColor,
    Color? waveColor,
    this.waveAmplitude = 40,
    this.waveFrequency = 1.5,
    Color? shapeColor,
    this.shapeSize = 220,
    Color? bubbleColor,
    this.bubbleCount = 25,
    this.minBubbleRadius = 8,
    this.maxBubbleRadius = 32,
    Color? starColor,
    this.starCount = 120,
    Color? gridColor,
    this.gridSize = 40.0,
    this.gridLineWidth = 1.2,
    this.glowColors,
    this.noiseIntensity = 0.15,
    Color? pulseColor,
    this.pulseCount = 5,
    this.pulseLineWidth = 2.5,
    this.child,
  })  : backgroundType = backgroundType ?? type ?? BackgroundType.gradient,
        particleColor = particleColor ?? animationColor ?? Colors.white,
        waveColor = waveColor ?? animationColor ?? Colors.blue,
        shapeColor = shapeColor ?? animationColor ?? Colors.purple,
        bubbleColor = bubbleColor ?? animationColor ?? Colors.cyan,
        starColor = starColor ?? animationColor ?? Colors.white,
        gridColor = gridColor ?? animationColor ?? Colors.cyan,
        pulseColor = pulseColor ?? animationColor ?? const Color(0xFF3B82F6);

  @override
  Widget build(BuildContext context) {
    switch (backgroundType) {
      case BackgroundType.gradient:
        return GradientBackground(colors: gradientColors);

      case BackgroundType.particles:
        return ParticleBackground(
          particleColor: particleColor,
          particleCount: particleCount,
          backgroundColor: backgroundColor ?? Colors.black,
        );

      case BackgroundType.waves:
        return WaveBackground(
          color: waveColor,
          amplitude: waveAmplitude,
          frequency: waveFrequency,
        );

      case BackgroundType.shapeMorph:
        return ShapeMorphBackground(color: shapeColor, size: shapeSize);

      case BackgroundType.bubbles:
        return BubbleBackground(
          bubbleColor: bubbleColor,
          bubbleCount: bubbleCount,
          minRadius: minBubbleRadius,
          maxRadius: maxBubbleRadius,
          backgroundColor: backgroundColor ?? const Color(0xFF0F172A),
        );

      case BackgroundType.starfield:
        return StarfieldBackground(
          starColor: starColor,
          starCount: starCount,
          backgroundColor: backgroundColor ?? const Color(0xFF030712),
        );

      case BackgroundType.grid:
        return GridBackground(
          gridColor: gridColor,
          gridSize: gridSize,
          lineWidth: gridLineWidth,
          backgroundColor: backgroundColor ?? const Color(0xFF090D16),
        );

      case BackgroundType.noiseGlow:
        return NoiseGlowBackground(
          glowColors: glowColors ??
              const [
                Color(0xFF6366F1),
                Color(0xFFEC4899),
                Color(0xFF06B6D4),
                Color(0xFF8B5CF6),
              ],
          noiseIntensity: noiseIntensity,
          backgroundColor: backgroundColor ?? const Color(0xFF070913),
        );

      case BackgroundType.pulse:
        return PulseBackground(
          pulseColor: pulseColor,
          pulseCount: pulseCount,
          lineWidth: pulseLineWidth,
          backgroundColor: backgroundColor ?? const Color(0xFF0F172A),
          child: child,
        );
    }
  }
}

typedef AnimationBackground = AnimatedBackground;

