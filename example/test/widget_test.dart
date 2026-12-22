import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('date field opens Imperial Persian calendar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ImperialPersianDateExampleApp());

    expect(find.text('انتخاب تاریخ شاهنشاهی'), findsNothing);

    await tester.tap(find.widgetWithIcon(IconButton, Icons.calendar_month));
    await tester.pumpAndSettle();

    expect(find.text('انتخاب تاریخ شاهنشاهی'), findsOneWidget);

    await tester.tap(find.text('15'));
    await tester.tap(find.text('تأیید'));
    await tester.pumpAndSettle();

    final textField = tester.widget<TextField>(find.byType(TextField));
    final controllerText = textField.controller?.text ?? '';
    expect(controllerText, matches(RegExp(r'^\d{4}/\d{2}/\d{2}$')));
    expect(controllerText.split('/')[2], '15');
  });
}
