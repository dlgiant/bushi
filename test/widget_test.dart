import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bushi/main.dart';

void main() {
  testWidgets('Home page renders title and tagline', (tester) async {
    await tester.pumpWidget(const BushiApp());

    expect(find.widgetWithText(AppBar, 'Bushi'), findsOneWidget);
    expect(find.text('Martial-arts technique, step by step.'), findsOneWidget);
  });
}
