import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:app/main.dart';

void main() {
  testWidgets("L'application démarre", (WidgetTester tester) async {
    await tester.pumpWidget(const MonApplication());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
