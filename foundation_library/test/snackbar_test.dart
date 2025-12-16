import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/snackbar.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('CommonSnackBar shows positive message', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => CommonSnackBar.showPositive(
                title: 'Saved',
                subtitle: 'All good',
              ),
              child: const Text('Show'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('All good'), findsOneWidget);

    // Let snackbar auto-dismiss to avoid ticker leaks
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
