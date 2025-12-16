import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/textfield.dart';

void main() {
  testWidgets('CommonTextField renders with label and hint', (tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CommonTextField(
            controller: controller,
            labelText: 'Name',
            hintText: 'Enter name',
          ),
        ),
      ),
    );

    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Enter name'), findsOneWidget);
  });

  testWidgets('OTPInputField uppercases and moves focus to next field', (tester) async {
    final c1 = TextEditingController();
    final c2 = TextEditingController();
    final f1 = FocusNode();
    final f2 = FocusNode();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              OTPInputField(controller: c1, focusNode: f1, nextFocusNode: f2),
              OTPInputField(controller: c2, focusNode: f2),
            ],
          ),
        ),
      ),
    );

    // Focus first field and type a lowercase letter
    f1.requestFocus();
    await tester.pump();
    await tester.enterText(find.byType(TextField).first, 'a');
    await tester.pump();

    // Uppercased and moved to second field
    expect(c1.text, 'A');
    expect(f2.hasFocus, isTrue);
  });
}
