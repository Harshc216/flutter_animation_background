import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('AnimationBackgroundApp renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AnimationBackgroundApp());
    expect(find.text('Animation Background'), findsWidgets);
  });
}

