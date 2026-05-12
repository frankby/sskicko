// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sskicko/main.dart';

void main() {
  testWidgets('MyApp renders injected home widget', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MyApp(
        home: Scaffold(
          body: Center(
            child: Text('test-home'),
          ),
        ),
      ),
    );

    expect(find.text('test-home'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
