import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/data_card.dart';

void main() {
  testWidgets('CommonAppCard renders body and optional footer', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CommonAppCard(
            body: const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Card Body'),
            ),
            showFooter: true,
            footerChildren: const [Text('Left'), Text('Right')],
          ),
        ),
      ),
    );

    expect(find.text('Card Body'), findsOneWidget);
    expect(find.text('Left'), findsOneWidget);
    expect(find.text('Right'), findsOneWidget);
  });
}
