import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/foundation_library.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('ErrorStateWidget shows provided title, message and loader',
      (tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: ErrorStateWidget(
          title: 'Network Error',
          message: 'Please check your connection.',
        ),
      ),
    );

    expect(find.text('Network Error'), findsOneWidget);
    expect(find.text('Please check your connection.'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    // Uses default icon when no imagePath provided
    expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
  });
}

