import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:blue_prescience_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app integration: navigate to evaluate page and submit form', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Financial clarity for schools'), findsOneWidget);
    expect(find.text('Key services'), findsOneWidget);

    final evaluateButton = find.widgetWithIcon(ElevatedButton, Icons.assessment_outlined);
    expect(evaluateButton, findsOneWidget);

    await tester.tap(evaluateButton);
    await tester.pumpAndSettle();

    expect(find.text('Evaluation'), findsOneWidget);
    expect(find.text('SUBMIT FORM'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Blue Prescience School');
    await tester.pumpAndSettle();

    await tester.tap(find.text('SUBMIT FORM'));
    await tester.pumpAndSettle();

    expect(find.text('Evaluation form submitted successfully.'), findsOneWidget);
  });
}
