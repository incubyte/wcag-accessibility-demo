import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/wcag_data.dart';
import 'package:wcag_accessibility_demo/screens/rule_detail_screen.dart';
import 'package:wcag_accessibility_demo/screens/section_screen.dart';

void main() {
  group('SectionScreen', () {
    testWidgets('displays Rule 1.1.1 with name and summary', (tester) async {
      final section = wcagPrinciples[0].sections[0];
      await tester.pumpWidget(
        MaterialApp(home: SectionScreen(section: section)),
      );

      expect(find.text('Text Alternatives'), findsOneWidget);
      expect(find.text('1.1.1'), findsOneWidget);
      expect(find.text('Non-text Content'), findsOneWidget);
    });

    testWidgets('tapping Rule 1.1.1 navigates to Rule Detail screen',
        (tester) async {
      final section = wcagPrinciples[0].sections[0];
      await tester.pumpWidget(
        MaterialApp(home: SectionScreen(section: section)),
      );

      await tester.tap(find.text('Non-text Content'));
      await tester.pumpAndSettle();

      // Should navigate to RuleDetailScreen
      expect(find.byType(SectionScreen), findsNothing);
      expect(find.byType(RuleDetailScreen), findsOneWidget);
    });

    testWidgets('placeholder rules with empty scenarios are not tappable',
        (tester) async {
      final section = wcagPrinciples[0].sections[1]; // Section 1.2
      await tester.pumpWidget(
        MaterialApp(home: SectionScreen(section: section)),
      );

      // Rule 1.2.1 should be visible
      expect(find.text('1.2.1'), findsOneWidget);

      // Tap should not navigate
      await tester.tap(find.text('Audio-only and Video-only (Prerecorded)'));
      await tester.pumpAndSettle();

      // Still on SectionScreen
      expect(find.byType(SectionScreen), findsOneWidget);
      expect(find.byType(RuleDetailScreen), findsNothing);
    });

    testWidgets('Section 1.3 rules with scenarios navigate to rule detail',
        (tester) async {
      final section = wcagPrinciples[0].sections[2]; // Section 1.3
      await tester.pumpWidget(
        MaterialApp(home: SectionScreen(section: section)),
      );

      await tester.tap(find.text('Info and Relationships'));
      await tester.pumpAndSettle();

      expect(find.byType(SectionScreen), findsNothing);
      expect(find.byType(RuleDetailScreen), findsOneWidget);
    });
  });
}
