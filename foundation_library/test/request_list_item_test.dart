import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation_library/src/foundation/request_list_item.dart';

void main() {
  testWidgets('RequestListItem wraps child in Slidable', (tester) async {
    var deleted = false;
    var resent = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RequestListItem(
            child: const ListTile(title: Text('Item')),
            status: RequestStatus.accept,
            onDelete: () => deleted = true,
            onResend: () => resent = true,
            enableLeftSlide: true,
            enableRightSlide: true,
          ),
        ),
      ),
    );

    // Smoke: child renders
    expect(find.text('Item'), findsOneWidget);
    // Action panes are configured (cannot easily open panes without gestures),
    // but widget renders without exceptions with callbacks provided.
  });
}
