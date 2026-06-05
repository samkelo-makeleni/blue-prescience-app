// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blue_prescience_app/main.dart';
import 'package:blue_prescience_app/widgets/dashboard/hero_feature_card.dart';

void main() {
  testWidgets('Dashboard page renders hero section and quick links', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Financial clarity for schools'), findsOneWidget);
    expect(find.text('Key services'), findsOneWidget);
    expect(find.text('Quick links'), findsOneWidget);
    expect(find.byType(HeroFeatureCard), findsNWidgets(3));
  });

  testWidgets('Evaluate readiness button navigates to evaluation page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final evaluateButton = find.widgetWithIcon(ElevatedButton, Icons.assessment_outlined);
    expect(evaluateButton, findsOneWidget);

    await tester.tap(evaluateButton);
    await tester.pumpAndSettle();

    expect(find.text('Evaluation'), findsOneWidget);
    expect(find.text('SUBMIT FORM'), findsOneWidget);
  });

  testWidgets('HeroFeatureCard shows title and icon', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HeroFeatureCard(
            title: 'Audit Readiness',
            icon: Icons.check_circle_outline,
            width: 140,
          ),
        ),
      ),
    );

    expect(find.text('Audit Readiness'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
  });
}
