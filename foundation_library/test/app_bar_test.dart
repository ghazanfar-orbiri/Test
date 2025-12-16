import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/app_bar.dart';

void main() {
  testWidgets('CommonAppBar renders title and optional back/logout', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          appBar: CommonAppBar(
            title: 'Hello',
            showBack: true,
            backText: 'Back',
            showLogout: true,
            logoutText: 'Logout',
          ),
        ),
      ),
    );

    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Back'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
  });
}
