import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/wcag_data.dart';
import 'package:wcag_accessibility_demo/screens/dashboard_screen.dart';

void main() {
  group('DashboardScreen', () {
    testWidgets('displays all 4 WCAG principles', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: DashboardScreen()),
      );

      expect(find.text('Perceivable'), findsOneWidget);
      expect(find.text('Operable'), findsOneWidget);
      expect(find.text('Understandable'), findsOneWidget);
      expect(find.text('Robust'), findsOneWidget);
    });

    testWidgets('marks principles without demo content as Coming Soon',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: DashboardScreen()),
      );

      // Principles without any rules should show "Coming Soon"
      final principlesWithoutRules = wcagPrinciples
          .where((p) => !p.sections.any((s) => s.rules.isNotEmpty))
          .length;
      expect(find.text('Coming Soon'), findsNWidgets(principlesWithoutRules));
    });

    testWidgets('tapping Perceivable card navigates to Principle screen',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: DashboardScreen()),
      );

      await tester.tap(find.text('Perceivable'));
      await tester.pumpAndSettle();

      // Should navigate to real PrincipleScreen with sections visible
      expect(find.text('Text Alternatives'), findsOneWidget);
      expect(find.byType(DashboardScreen), findsNothing);
    });
  });
}
