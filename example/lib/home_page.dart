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
          child: AnimatedBackground(
            backgroundType: BackgroundType.gradient,
          ),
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
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                AnimatedButton(
                  text: 'Animated Button',
                  icon: Icons.touch_app,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Button pressed'),
                      ),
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
      appBar: AppBar(
        title: const Text('Animation Background'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Animation Background',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Beautiful animated backgrounds and interactive widgets.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 25),

          _AnimationCard(
            icon: Icons.gradient,
            title: 'Gradient Animation',
            subtitle: 'Smooth animated color transitions',
            onTap: () => _showGradient(context),
          ),

          _AnimationCard(
            icon: Icons.blur_on,
            title: 'Particle Animation',
            subtitle: 'Floating animated particles',
            onTap: () => _showParticles(context),
          ),

          _AnimationCard(
            icon: Icons.waves,
            title: 'Wave Animation',
            subtitle: 'Smooth animated wave effect',
            onTap: () => _showWaves(context),
          ),

          _AnimationCard(
            icon: Icons.blur_circular,
            title: 'Shape Morphing',
            subtitle: 'Animated morphing shape',
            onTap: () => _showShapeMorph(context),
          ),

          _AnimationCard(
            icon: Icons.touch_app,
            title: 'Button Animation',
            subtitle: 'Press and scale animation',
            onTap: () => _showButton(context),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// ANIMATION CARD
// ------------------------------------------------------------

class _AnimationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AnimationCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: CircleAvatar(
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
}

// ------------------------------------------------------------
// ANIMATION DEMO PAGE
// ------------------------------------------------------------

class _AnimationDemoPage extends StatelessWidget {
  final String title;
  final Widget child;

  const _AnimationDemoPage({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: child,
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}