# flutter_animation_background

[![Flutter Version](https://img.shields.io/badge/Flutter-%3E%3D1.17.0-blue.svg)](https://flutter.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange.svg)](#)

**flutter_animation_background** is a premium, highly customizable, and performance-optimized animation package for Flutter. It features dynamic custom-painted background animations (Gradients, Particles, Waves, Shape Morphing, Starfield, Cyber Grid, Noise Glow, and Concentric Radial Pulse), custom animated gradient borders (`AnimatedBorder` / `ZoAnimatedGradientBorder`), and interactive widgets.

---

## 📷 Preview

<p align="center">
  <img src="assets/animated_backgrounds.gif" alt="Flutter Animation Background Preview" width="320"/>
</p>

*A suite of high-fidelity animated backgrounds, custom glowing gradient borders, and interactive animated buttons with live card previews.*

---

## ✨ Features

- **🎨 8 Dynamic Animated Background Types**
  - **Gradient**: Smooth shifting multi-color background transitions.
  - **Particles**: Floating, customizable particles drifting effortlessly.
  - **Waves**: Fluid animated sine wave motion with configurable amplitude and frequency.
  - **Shape Morphing**: Morphing geometric shapes with smooth scale and rotation.
  - **Bubbles**: Rising translucent bubbles with custom min/max radii.
  - **Starfield**: Warp-speed 3D deep space starfield simulation.
  - **Grid**: Cyberpunk-style animated scrolling grid lines with glowing intersection nodes.
  - **Noise Glow**: Cinematic pulsating glowing light orbs overlaid with a tactile procedural grain noise texture.
  - **Radial Pulse**: Concentric expanding radial pulse waves radiating outwards across full screen bounds.
- **✨ Custom Animated Gradient Borders (`AnimatedBorder` / `ZoAnimatedGradientBorder`)**
  - Wrap any child widget (cards, buttons, avatars, inputs) with animated gradient borders.
  - Supports 3 distinct animation styles: **Rotating Sweep**, **Pulsing Glow**, and **Shimmer Beam**.
  - Configurable outer ambient blur aura (`glowRadius`), thickness, corner radii, and speed.
- **🔘 Interactive Animated Widgets (`AnimatedButton`)**
  - Smooth scale & tap response buttons with icon and customizable elevation.
- **🚀 Pure Flutter & Zero Asset Overhead**
  - Built entirely using custom Flutter Canvas painters and Dart math algorithms—no large image or video assets required.

---

## 📦 Installation

To use this package in your Flutter project, add it to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_animation_background: ^0.0.1
```

Or reference it directly from Git:

```yaml
dependencies:
  flutter_animation_background:
    git:
      url: https://github.com/your_username/flutter_animation_background.git
      ref: main
```

---

## 🚀 Usage

Import the package in your Dart code:

```dart
import 'package:flutter_animation_background/flutter_animation_background.dart';
```

### 1. Simple Animated Background
Use the `AnimatedBackground` widget by specifying your desired `backgroundType`:

```dart
AnimatedBackground(
  backgroundType: BackgroundType.gradient,
  gradientColors: const [Colors.indigo, Colors.purple, Colors.pink],
)
```

### 2. Cinematic Noise Glow Background
Create a modern frosted grain glow background with animated light orbs:

```dart
AnimatedBackground(
  backgroundType: BackgroundType.noiseGlow,
  glowColors: const [
    Color(0xFF6366F1),
    Color(0xFFEC4899),
    Color(0xFF06B6D4),
  ],
  noiseIntensity: 0.18,
  backgroundColor: const Color(0xFF070913),
)
```

### 3. Full-Screen Radial Pulse Background
Render expanding concentric pulse waves originating from center or behind a central icon:

```dart
AnimatedBackground(
  backgroundType: BackgroundType.pulse,
  pulseColor: const Color(0xFF3B82F6),
  pulseCount: 5,
  pulseLineWidth: 2.5,
  backgroundColor: const Color(0xFF0F172A),
  child: const Icon(
    Icons.radio_button_checked,
    size: 48,
    color: Colors.blueAccent,
  ),
)
```

### 4. Custom Animated Gradient Border (`AnimatedBorder` / `ZoAnimatedGradientBorder`)
Wrap any widget with a dynamic rotating, pulsing, or shimmering border glow:

```dart
AnimatedBorder(
  borderThickness: 3.5,
  borderRadius: BorderRadius.circular(20),
  glowRadius: 10.0,
  animationType: BorderAnimationType.rotating,
  gradientColors: const [
    Colors.cyan,
    Colors.purpleAccent,
    Colors.pinkAccent,
    Colors.cyan,
  ],
  child: Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF1E293B),
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Text(
      'Rotating Border Card',
      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    ),
  ),
)
```

### 5. Interactive Animated Button
Add a tactile scaling button with built-in press animation:

```dart
AnimatedButton(
  text: 'Get Started',
  icon: Icons.rocket_launch,
  buttonColor: Colors.deepPurple,
  onPressed: () {
    print('Button Pressed!');
  },
)
```

---

## 🛠️ API Reference

### `AnimatedBackground` Properties

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `backgroundType` | `BackgroundType` | `gradient` | Selected background animation type (`gradient`, `particles`, `waves`, `shapeMorph`, `bubbles`, `starfield`, `grid`, `noiseGlow`, `pulse`). |
| `gradientColors` | `List<Color>` | `[blue, purple, pink]` | Color palette for the gradient animation. |
| `particleColor` | `Color` | `Colors.white` | Color of floating particles. |
| `particleCount` | `int` | `40` | Number of floating particles. |
| `waveColor` | `Color` | `Colors.blue` | Color of animated waves. |
| `waveAmplitude` | `double` | `40.0` | Peak height amplitude of the wave curves. |
| `waveFrequency` | `double` | `1.5` | Speed frequency of wave oscillations. |
| `shapeColor` | `Color` | `Colors.purple` | Color of morphing shapes. |
| `shapeSize` | `double` | `220.0` | Size bounds of morphing shapes. |
| `starColor` | `Color` | `Colors.white` | Color of warp speed stars. |
| `starCount` | `int` | `120` | Total number of 3D stars in starfield mode. |
| `gridColor` | `Color` | `Colors.cyan` | Grid line and node glow color. |
| `gridSize` | `double` | `40.0` | Width/height spacing of grid squares. |
| `glowColors` | `List<Color>?` | `null` | Color palette for Noise Glow light orbs. |
| `noiseIntensity` | `double` | `0.15` | Procedural grain noise opacity (0.0 to 1.0). |
| `pulseColor` | `Color` | `Color(0xFF3B82F6)` | Color of concentric expanding pulse waves. |
| `pulseCount` | `int` | `5` | Number of active expanding pulse wave rings. |
| `backgroundColor` | `Color?` | `null` | Base background fill color. |
| `child` | `Widget?` | `null` | Optional child widget positioned over the animation. |

---

### `AnimatedBorder` (`ZoAnimatedGradientBorder`) Properties

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `child` | `Widget` | *Required* | Inner widget wrapped inside the animated border. |
| `gradientColors` | `List<Color>` | `[cyan, purple, pink, cyan]` | Gradient colors used for the border animation. |
| `borderThickness` | `double` | `3.0` | Stroke line thickness of the border. |
| `borderRadius` | `BorderRadius` | `BorderRadius.circular(16)` | Outer corner radius of the border box. |
| `glowRadius` | `double` | `8.0` | Blur spread radius for outer ambient aura glow (set `0.0` for crisp sharp border). |
| `duration` | `Duration` | `Duration(seconds: 3)` | Full animation cycle duration. |
| `animationType` | `BorderAnimationType` | `rotating` | Animation style (`rotating`, `pulsing`, `shimmer`). |
| `backgroundColor` | `Color?` | `null` | Fill color inside the border box. |
| `padding` | `EdgeInsetsGeometry` | `EdgeInsets.zero` | Padding around the child widget. |

---

### `PulseBackground` Properties

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `pulseColor` | `Color` | `Color(0xFF3B82F6)` | Color of pulse rings and radial glow. |
| `pulseCount` | `int` | `5` | Number of active concentric pulse wave rings. |
| `duration` | `Duration` | `Duration(seconds: 4)` | Single pulse wave expansion cycle duration. |
| `minRadius` | `double` | `0.0` | Starting radius at center origin. |
| `maxRadius` | `double?` | `null` | Maximum expansion radius (defaults to full screen bounds). |
| `lineWidth` | `double` | `2.5` | Stroke width of pulse rings. |
| `glowStyle` | `bool` | `true` | Enables soft radial gradient glow disk fill with pulse rings. |
| `backgroundColor` | `Color` | `Color(0xFF0F172A)` | Background fill color. |
| `child` | `Widget?` | `null` | Optional centered widget overlay. |

---

## 📄 License

```lic
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
