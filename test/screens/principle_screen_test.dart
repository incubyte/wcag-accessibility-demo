import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/wcag_data.dart';
import 'package:wcag_accessibility_demo/screens/dashboard_screen.dart';
import 'package:wcag_accessibility_demo/screens/principle_screen.dart';

void main() {
  group('PrincipleScreen', () {
    testWidgets('displays all 4 sections for Perceivable', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: PrincipleScreen(principle: wcagPrinciples[0])),
      );

      expect(find.text('Perceivable'), findsOneWidget);
      expect(find.text('Text Alternatives'), findsOneWidget);
      expect(find.text('Time-based Media'), findsOneWidget);
      expect(find.text('Adaptable'), findsOneWidget);
      expect(find.text('Distinguishable'), findsOneWidget);
    });

    testWidgets('sections without rules show Coming Soon', (tester) async {
      final principle = wcagPrinciples[0];
      await tester.pumpWidget(
        MaterialApp(home: PrincipleScreen(principle: principle)),
      );

      final sectionsWithoutRules =
          principle.sections.where((s) => s.rules.isEmpty).length;
      expect(find.text('Coming Soon'), findsNWidgets(sectionsWithoutRules));
    });

    testWidgets('tapping Text Alternatives navigates to SectionScreen',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: PrincipleScreen(principle: wcagPrinciples[0])),
      );

      await tester.tap(find.text('Text Alternatives'));
      await tester.pumpAndSettle();

      expect(find.text('Non-text Content'), findsOneWidget);
    });

    testWidgets('back button returns to previous screen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: DashboardScreen()),
      );

      // Navigate to PrincipleScreen
      await tester.tap(find.text('Perceivable'));
      await tester.pumpAndSettle();

      expect(find.text('Text Alternatives'), findsOneWidget);

      // Navigate back
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('WCAG 2.2 Accessibility Demo'), findsOneWidget);
    });
  });
}
