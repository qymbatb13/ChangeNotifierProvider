// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('показывает профиль и обновляет имя', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Mark'), findsOneWidget);
    expect(find.text('Возраст: 33'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Alice');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(find.text('Alice'), findsOneWidget);
  });
}
