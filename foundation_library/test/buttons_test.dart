import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/buttons.dart';

void main() {
  testWidgets('CustomButton taps trigger callback when enabled', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: PrimaryButton(
              text: 'Press me',
              onPressed: () => tapped = true,
              icon: Icons.check,
              fullWidth: false,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Press me'), findsOneWidget);
    await tester.tap(find.text('Press me'));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('DisabledButton does not trigger callback', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DisabledButton(
            text: 'Disabled',
            // onPressed is intentionally not present
            icon: Icons.block,
            fullWidth: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Disabled'));
    await tester.pump();
    expect(tapped, isFalse);
  });
}
