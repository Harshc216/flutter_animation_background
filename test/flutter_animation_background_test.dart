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

