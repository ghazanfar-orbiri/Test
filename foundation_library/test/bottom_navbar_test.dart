import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/bottom_navbar.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('MainNavigationScreen switches tabs and routes', (tester) async {
    final pages = [
      GetPage(
        name: '/a',
        page: () => const Scaffold(body: Center(child: Text('Page A'))),
      ),
      GetPage(
        name: '/b',
        page: () => const Scaffold(body: Center(child: Text('Page B'))),
      ),
    ];

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: pages,
        initialRoute: '/',
        home: MainNavigationScreen(
          navigationItems: const [
            NavigationItem(assetPath: 'does/not/exist.png', label: 'A', route: '/a'),
            NavigationItem(assetPath: 'does/not/exist.png', label: 'B', route: '/b'),
          ],
        ),
      ),
    );

    // Initially shows Page A
    await tester.pumpAndSettle();
    expect(find.text('Page A'), findsOneWidget);

    // Tap on B
    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(find.text('Page B'), findsOneWidget);
  });
}
