import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_8/main.dart';

void main() {
  testWidgets('Calculator basic operations test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify initial state shows empty Result
    expect(find.text('Result: '), findsOneWidget);

    // Enter numbers in text fields
    await tester.enterText(find.widgetWithText(TextField, 'Number 1'), '15');
    await tester.enterText(find.widgetWithText(TextField, 'Number 2'), '3');

    // Tap '+' operator and check result
    await tester.tap(find.text('+'));
    await tester.pump();
    expect(find.text('Result: 18'), findsOneWidget);

    // Tap '-' operator and check result
    await tester.tap(find.text('-'));
    await tester.pump();
    expect(find.text('Result: 12'), findsOneWidget);

    // Tap '*' operator and check result
    await tester.tap(find.text('*'));
    await tester.pump();
    expect(find.text('Result: 45'), findsOneWidget);

    // Tap '÷' operator and check result
    await tester.tap(find.text('÷'));
    await tester.pump();
    expect(find.text('Result: 5'), findsOneWidget);
  });

  testWidgets('Calculator divide by zero test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.widgetWithText(TextField, 'Number 1'), '10');
    await tester.enterText(find.widgetWithText(TextField, 'Number 2'), '0');

    await tester.tap(find.text('÷'));
    await tester.pump();
    expect(find.text('Result: Cannot divide by 0'), findsOneWidget);
  });
}
