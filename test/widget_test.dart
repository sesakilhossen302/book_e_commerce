// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:book_e_commerce/main.dart';

void main() {
  testWidgets('Login page elements smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the brand tagline and headers are present
    expect(find.text('Read at the speed of sight'), findsOneWidget);
    expect(find.text('Welcome back.'), findsOneWidget);
    expect(find.text('Sign in to your library.'), findsOneWidget);

    // Verify that EMAIL and PASSWORD input labels are present in uppercase
    expect(find.text('EMAIL'), findsOneWidget);
    expect(find.text('PASSWORD'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);

    // Verify that the Sign in button is present
    expect(find.text('Sign in'), findsOneWidget);
    
    // Verify that Apple and Google social sign-in buttons are visible
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);

    // Verify footer registration text
    expect(find.text('No account? '), findsOneWidget);
    expect(find.text('Create one'), findsOneWidget);
  });
}
