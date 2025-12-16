import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/loading_elevated_button.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('LoadingElevatedButton shows progress while awaiting onPressed', (tester) async {
    final isLoading = false.obs;
    final completer = Completer<void>();

    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: LoadingElevatedButton(
            text: 'Continue',
            isLoading: isLoading,
            onPressed: () async {
              await Future<void>.delayed(const Duration(milliseconds: 10));
              completer.complete();
            },
          ),
        ),
      ),
    );

    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pump(); // start
    // Loading indicator appears
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Finish the async work
    await tester.pump(const Duration(milliseconds: 20));
    await completer.future;
    await tester.pump();

    // Loading indicator disappears, text returns
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Continue'), findsOneWidget);
  });
}
