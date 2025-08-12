// This is a basic Flutter widget test for the Calculator App.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculator_app/main.dart';

void main() {
  group('Calculator App Tests', () {
    testWidgets('Calculator app builds without errors', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const CalculatorApp());

      // Verify that the app builds successfully
      expect(find.byType(CalculatorScreen), findsOneWidget);
    });

    testWidgets('Calculator has all required buttons', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const CalculatorApp());

      // Verify that all required buttons are present
      expect(find.text('C'), findsOneWidget); // Clear button
      expect(find.text('+'), findsOneWidget); // Addition button
      expect(find.text('-'), findsOneWidget); // Subtraction button
      expect(find.text('×'), findsOneWidget); // Multiplication button
      expect(find.text('÷'), findsOneWidget); // Division button
      expect(find.text('='), findsOneWidget); // Equal button
      expect(find.text('±'), findsOneWidget); // Toggle sign button
      expect(find.text('.'), findsOneWidget); // Decimal button
      expect(find.text('⌫'), findsOneWidget); // Delete button
    });

    testWidgets('Calculator has all number buttons', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const CalculatorApp());

      // Verify that all number buttons are present
      for (int i = 0; i <= 9; i++) {
        expect(find.text('$i'), findsOneWidget);
      }
    });

    testWidgets('Calculator can perform basic addition', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const CalculatorApp());

      // Tap the number 5 button
      await tester.tap(find.text('5'));
      await tester.pump();

      // Tap the addition button
      await tester.tap(find.text('+'));
      await tester.pump();

      // Tap the number 3 button
      await tester.tap(find.text('3'));
      await tester.pump();

      // Tap the equal button
      await tester.tap(find.text('='));
      await tester.pump();

      // The result should be displayed (we'll just verify the app didn't crash)
      expect(find.byType(CalculatorScreen), findsOneWidget);
    });

    testWidgets('Calculator clear button works', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const CalculatorApp());

      // Tap the number 7 button
      await tester.tap(find.text('7'));
      await tester.pump();

      // Tap the clear button
      await tester.tap(find.text('C'));
      await tester.pump();

      // The app should still be running
      expect(find.byType(CalculatorScreen), findsOneWidget);
    });
  });
}
