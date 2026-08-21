import 'package:flutter/material.dart';
import 'package:flutter_animation_background/flutter_animation_background.dart';

class AnimationBackgroundHomePage extends StatelessWidget {
  const AnimationBackgroundHomePage({super.key});

  void _showGradient(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Gradient Animation',
          child: AnimatedBackground(backgroundType: BackgroundType.gradient),
        ),
      ),
    );
  }

  void _showParticles(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Particle Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.particles,
            particleColor: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showWaves(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Wave Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.waves,
            waveColor: Colors.blue,
          ),
        ),
      ),
    );
  }

  void _showShapeMorph(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Shape Morphing',
          child: AnimatedBackground(
            backgroundType: BackgroundType.shapeMorph,
            shapeColor: Colors.deepPurple,
          ),
        ),
      ),
    );
  }

  void _showStarfield(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Starfield Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.starfield,
            starColor: Colors.white,
            backgroundColor: Color(0xFF030712),
          ),
        ),
      ),
    );
  }

  void _showGrid(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Grid Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.grid,
            gridColor: Colors.cyan,
            backgroundColor: Color(0xFF090D16),
          ),
        ),
      ),
    );
  }

  void _showNoiseGlow(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Noise Glow Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.noiseGlow,
            backgroundColor: Color(0xFF070913),
          ),
        ),
      ),
    );
  }

  void _showPulse(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _AnimationDemoPage(
          title: 'Radial Pulse Animation',
          child: AnimatedBackground(
            backgroundType: BackgroundType.pulse,
            pulseColor: Color(0xFF3B82F6),
            backgroundColor: Color(0xFF0F172A),
            child: Icon(
              Icons.radio_button_checked,
              size: 48,
              color: Colors.blueAccent,
            ),
          ),
        ),
      ),
    );
  }

  void _showAnimatedBorder(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Animated Border')),
          backgroundColor: const Color(0xFF0F172A),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Rotating Gradient Card
                  AnimatedBorder(
                    borderThickness: 4,
                    borderRadius: BorderRadius.circular(20),
                    glowRadius: 12,
                    animationType: BorderAnimationType.rotating,
                    gradientColors: const [
                      Colors.cyan,
                      Colors.purpleAccent,
                      Colors.pinkAccent,
                      Colors.cyan,
                    ],
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.cyan, size: 36),
                          SizedBox(height: 12),
                          Text(
                            'Rotating Border Glow',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Smooth rotating sweep gradient border with outer aura glow',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Pulsing Gradient Card
                  AnimatedBorder(
                    borderThickness: 3,
                    borderRadius: BorderRadius.circular(16),
                    glowRadius: 10,
                    animationType: BorderAnimationType.pulsing,
                    gradientColors: const [
                      Colors.amber,
                      Colors.deepOrange,
                    ],
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bolt, color: Colors.amber, size: 28),
                          SizedBox(width: 12),
                          Text(
                            'Pulsing Glow Border',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Shimmer Border Button
                  AnimatedBorder(
                    borderThickness: 2.5,
                    borderRadius: BorderRadius.circular(30),
                    glowRadius: 6,
                    animationType: BorderAnimationType.shimmer,
                    gradientColors: const [
                      Colors.blue,
                      Color(0xFF10B981),
                      Colors.blue,
                    ],
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'Shimmer Border Button',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showButton(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Button Animation',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                AnimatedButton(
                  text: 'Animated Button',
                  icon: Icons.touch_app,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Button pressed')),
                    );
                  },
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 25),
          const Text(
            'Animation Background',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Beautiful animated backgrounds and interactive widgets with live card previews.',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 25),

          _AnimationCard(
            icon: Icons.gradient,
            title: 'Gradient Animation',
            subtitle: 'Smooth animated color transitions',
            backgroundType: BackgroundType.gradient,
            onTap: () => _showGradient(context),
          ),

          _AnimationCard(
            icon: Icons.blur_on,
            title: 'Particle Animation',
            subtitle: 'Floating animated particles',
            backgroundType: BackgroundType.particles,
            animationColor: Colors.white,
            previewBackgroundColor: Colors.black87,
            onTap: () => _showParticles(context),
          ),

          _AnimationCard(
            icon: Icons.waves,
            title: 'Wave Animation',
            subtitle: 'Smooth animated wave effect',
            backgroundType: BackgroundType.waves,
            animationColor: Colors.blue,
            onTap: () => _showWaves(context),
          ),

          _AnimationCard(
            icon: Icons.blur_circular,
            title: 'Shape Morphing',
            subtitle: 'Animated morphing shape',
            backgroundType: BackgroundType.shapeMorph,
            animationColor: Colors.deepPurple,
            shapeSize: 80,
            onTap: () => _showShapeMorph(context),
          ),

          _AnimationCard(
            icon: Icons.auto_awesome,
            title: 'Starfield Animation',
            subtitle: '3D deep space warp speed stars',
            backgroundType: BackgroundType.starfield,
            animationColor: Colors.white,
            previewBackgroundColor: const Color(0xFF030712),
            onTap: () => _showStarfield(context),
          ),

          _AnimationCard(
            icon: Icons.grid_4x4,
            title: 'Grid Animation',
            subtitle: 'Futuristic animated scrolling grid',
            backgroundType: BackgroundType.grid,
            animationColor: Colors.cyan,
            previewBackgroundColor: const Color(0xFF090D16),
            onTap: () => _showGrid(context),
          ),

          _AnimationCard(
            icon: Icons.grain,
            title: 'Noise Glow Animation',
            subtitle: 'Cinematic pulsating glowing blobs with grain noise',
            backgroundType: BackgroundType.noiseGlow,
            previewBackgroundColor: const Color(0xFF070913),
            onTap: () => _showNoiseGlow(context),
          ),

          _AnimationCard(
            icon: Icons.radar,
            title: 'Radial Pulse Animation',
            subtitle: 'Expanding concentric radial pulse waves',
            backgroundType: BackgroundType.pulse,
            previewBackgroundColor: const Color(0xFF0F172A),
            onTap: () => _showPulse(context),
          ),

          _AnimationCard(
            icon: Icons.crop_square_rounded,
            title: 'Animated Border',
            subtitle: 'Dynamic rotating gradient & glowing borders for widgets',
            previewBackgroundColor: const Color(0xFF0F172A),
            previewWidget: Center(
              child: AnimatedBorder(
                borderThickness: 3,
                borderRadius: BorderRadius.circular(16),
                glowRadius: 8,
                gradientColors: const [
                  Colors.cyan,
                  Colors.purpleAccent,
                  Colors.pinkAccent,
                  Colors.cyan,
                ],
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, color: Colors.cyan, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Animated Border',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            onTap: () => _showAnimatedBorder(context),
          ),

          _AnimationCard(
            icon: Icons.touch_app,
            title: 'Button Animation',
            subtitle: 'Press and scale animation',
            previewWidget: Center(
              child: AnimatedButton(
                text: 'Try Pressing',
                icon: Icons.touch_app,
                onPressed: () {},
              ),
            ),
            onTap: () => _showButton(context),
          ),
        ],
      ),
    );
  }
}

class _AnimationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final BackgroundType? backgroundType;
  final Widget? previewWidget;
  final Color? animationColor;
  final Color? previewBackgroundColor;
  final double? shapeSize;

  const _AnimationCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.backgroundType,
    this.previewWidget,
    this.animationColor,
    this.previewBackgroundColor,
    this.shapeSize,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Live Preview Header Box
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      color: previewBackgroundColor ?? Colors.grey.shade100,
                      child:
                          previewWidget ??
                          (backgroundType != null
                              ? AnimatedBackground(
                                  backgroundType: backgroundType!,
                                  particleColor: animationColor ?? Colors.white,
                                  waveColor: animationColor ?? Colors.blue,
                                  waveAmplitude: 20,
                                  shapeColor:
                                      animationColor ?? Colors.deepPurple,
                                  shapeSize: shapeSize ?? 220,
                                )
                              : const SizedBox.shrink()),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.play_arrow_rounded,
                            size: 12,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'LIVE PREVIEW',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              leading: CircleAvatar(
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withValues(alpha: 0.1),
                child: Icon(icon, color: Theme.of(context).primaryColor),
              ),
              title: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimationDemoPage extends StatelessWidget {
  final String title;
  final Widget child;

  const _AnimationDemoPage({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: child,
    );
  }
}
