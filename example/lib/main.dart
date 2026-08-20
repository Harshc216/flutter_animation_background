import 'package:flutter/material.dart';

import 'home_page.dart';

void main() {
  runApp(const AnimationBackgroundApp());
}

class AnimationBackgroundApp extends StatelessWidget {
  const AnimationBackgroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animation Background',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AnimationBackgroundHomePage(),
    );
  }
}
