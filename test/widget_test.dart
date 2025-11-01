// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:glassmorphic_login/main.dart';

void main() {
  testWidgets('renders AI chat interface', (tester) async {
    await tester.pumpWidget(const BreezeAIChatApp());

    // Verify the welcome screen appears when no messages
    expect(find.text('Type to Ask'), findsOneWidget);
    expect(find.text('Start a conversation with your AI assistant'), findsOneWidget);

    // Verify input field exists
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Ask Anything'), findsOneWidget);
  });

  testWidgets('sends and receives messages', (tester) async {
    await tester.pumpWidget(const BreezeAIChatApp());

    // Find and tap the text field
    final textField = find.byType(TextField);
    expect(textField, findsOneWidget);

    // Enter text
    await tester.enterText(textField, 'Hello');
    await tester.pump();

    // Find and tap the send button
    final sendButton = find.byIcon(Icons.arrow_upward_rounded);
    expect(sendButton, findsOneWidget);
    await tester.tap(sendButton);
    await tester.pump();

    // Verify user message appears
    expect(find.text('Hello'), findsOneWidget);

    // Wait for AI response
    await tester.pump(const Duration(milliseconds: 1500));

    // Verify AI response appears
    expect(find.text('Hello! How can I assist you today?'), findsOneWidget);
  });
}
