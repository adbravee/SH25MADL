import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Text widget displays "Hello"', (WidgetTester tester) async {
    // Step 3: Build a MaterialApp with a Text widget
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Hello'),
          ),
        ),
      ),
    );

    // Step 4: Verify that the text "Hello" is found on the screen
    expect(find.text('Hello'), findsOneWidget);
  });
}
