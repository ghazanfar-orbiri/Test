import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/bottom_sheet.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('CommonBottomSheet shows provided content', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => CommonBottomSheet.show(body: const [Text('Hello Sheet')]),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Hello Sheet'), findsOneWidget);
  });
}
