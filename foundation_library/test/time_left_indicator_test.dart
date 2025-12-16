import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/time_left_indicator.dart';

void main() {
  testWidgets('TimeLeftIndicator sets semantics value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 200, child: TimeLeftIndicator(value: 0.2, minHeight: 8)),
        ),
      ),
    );

    final semantics = tester.getSemantics(find.byType(TimeLeftIndicator));
    expect(semantics.label, isNotNull);
    expect(semantics.value, '20%');
  });
}
