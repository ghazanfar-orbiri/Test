import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/stepper.dart';

void main() {
  testWidgets('MultiStepSetupWidget renders steps and statuses', (tester) async {
    final steps = [
      SetupStepData(
        stepNumber: 'Step 1',
        title: 'Allow notifications',
        description: 'We recommend enabling notifications.',
        buttonText: 'Enable permissions',
        timeEstimate: 'Takes about 1 minute. One time only.',
        isActive: false,
        isError: true,
      ),
      SetupStepData(
        stepNumber: 'Step 2',
        title: 'Create your circle',
        description: 'Add your children and connect.',
        buttonText: 'Add a child',
        isCompleted: true,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MultiStepSetupWidget(steps: steps),
        ),
      ),
    );

    expect(find.text('Allow notifications'), findsOneWidget);
    expect(find.text('Create your circle'), findsOneWidget);
    expect(find.text('Enable permissions'), findsOneWidget);
  });
}
