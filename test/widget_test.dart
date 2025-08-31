// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tiktok_clone/main.dart';

void main() {
  testWidgets('Todo app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // App loads with title and add button
    expect(find.text('Todos'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);

    // Initially no items
    expect(find.byType(Dismissible), findsNothing);

    // Add an item
    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // One item appears
    expect(find.byType(Dismissible), findsOneWidget);

    // Toggle complete via checkbox
    expect(find.byType(Checkbox), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    // Delete via swipe
    final dismissible = find.byType(Dismissible).first;
    await tester.drag(dismissible, const Offset(-500, 0));
    await tester.pumpAndSettle();

    // No items remain
    expect(find.byType(Dismissible), findsNothing);
  });
}
