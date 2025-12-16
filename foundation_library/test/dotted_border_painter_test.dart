import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/dotted_border.dart';

void main() {
  testWidgets('DottedBorderPainter paints without crashing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomPaint(
            size: const Size(200, 100),
            painter: DottedBorderPainter(
              color: Colors.blue,
              strokeWidth: 2,
              dashWidth: 4,
              gap: 2,
            ),
          ),
        ),
      ),
    );

    // Simply ensure it renders (there may be multiple CustomPaint widgets)
    expect(find.byType(CustomPaint), findsWidgets);
  });
}
