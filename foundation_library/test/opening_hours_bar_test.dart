import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/opening_hours_bar.dart';

void main() {
  testWidgets('OpeningHoursBar shows slot label', (tester) async {
    final slots = [
      DayTimeSlot.hhmm('09:00', '17:30'),
    ];

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 300,
            child: OpeningHoursBar(slots: [DayTimeSlot(startMinutes: 540, endMinutes: 1050)]),
          ),
        ),
      ),
    );

    expect(find.text('09:00–17:30'), findsOneWidget);
  });
}
