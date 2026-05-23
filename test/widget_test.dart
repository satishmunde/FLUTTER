import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/features/auth/presentation/pages/login_page.dart';

void main() {
  testWidgets('System smoke test - loads login page successfully', (WidgetTester tester) async {
    // Build our LoginPage widget in isolation wrapped in ProviderScope and MaterialApp.
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: LoginPage(),
        ),
      ),
    );

    // Let initial animations/frames trigger
    await tester.pump(const Duration(seconds: 1));

    // Verify that the login page renders elements properly
    expect(find.text('Enterprise Portal'), findsOneWidget);
  });
}
