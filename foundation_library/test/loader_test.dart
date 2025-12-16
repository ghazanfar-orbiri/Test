import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/loader.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('IsLoading shows a CircularProgressIndicator', (tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(
        home: IsLoading(),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
