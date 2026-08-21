import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_animation_background/flutter_animation_background.dart';

void main() {
  testWidgets('AnimatedBackground renders correctly for all BackgroundTypes',
      (WidgetTester tester) async {
    for (final type in BackgroundType.values) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedBackground(backgroundType: type),
          ),
        ),
      );
      expect(find.byType(AnimatedBackground), findsOneWidget);
    }
  });

  testWidgets('NoiseGlowBackground renders correctly with custom properties',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: NoiseGlowBackground(
            glowColors: [Colors.red, Colors.blue],
            noiseIntensity: 0.2,
            speed: 1.5,
            glowCount: 3,
          ),
        ),
      ),
    );
    expect(find.byType(NoiseGlowBackground), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(NoiseGlowBackground),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
  });

  testWidgets('PulseBackground renders correctly with custom properties and child',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PulseBackground(
            pulseColor: Colors.blue,
            pulseCount: 4,
            child: Icon(Icons.star),
          ),
        ),
      ),
    );
    expect(find.byType(PulseBackground), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(PulseBackground),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
  });

  testWidgets('AnimatedBorder renders child and CustomPaint correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedBorder(
            borderThickness: 4,
            glowRadius: 10,
            gradientColors: [Colors.cyan, Colors.purple],
            child: Text('Border Content'),
          ),
        ),
      ),
    );
    expect(find.byType(AnimatedBorder), findsOneWidget);
    expect(find.text('Border Content'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AnimatedBorder),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
  });

  testWidgets('AnimatedButton renders text and triggers callback',
      (WidgetTester tester) async {
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AnimatedButton(
            text: 'Test Button',
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    expect(find.text('Test Button'), findsOneWidget);
    await tester.tap(find.byType(AnimatedButton));
    expect(pressed, isTrue);
  });
}

