import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/rule_card.dart';

void main() {
  final testRule = Rule(
    id: 'r1',
    number: '1.1.1',
    name: 'Non-text Content',
    level: 'A',
    description:
        'All non-text content has a text alternative that serves the same purpose.',
  );

  group('RuleCard', () {
    testWidgets('displays rule number, name, level, and description',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RuleCard(rule: testRule, onTap: () {}),
          ),
        ),
      );

      expect(find.text('1.1.1'), findsOneWidget);
      expect(find.text('Non-text Content'), findsOneWidget);
      expect(find.textContaining('A'), findsWidgets);
      expect(
          find.text(
              'All non-text content has a text alternative that serves the same purpose.'),
          findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RuleCard(
              rule: testRule,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(RuleCard));
      expect(tapped, isTrue);
    });

    testWidgets('renders with reduced opacity when onTap is null',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RuleCard(rule: testRule, onTap: null),
          ),
        ),
      );

      final opacity = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacity.opacity, 0.5);
    });

    testWidgets('renders with full opacity when onTap is provided',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RuleCard(rule: testRule, onTap: () {}),
          ),
        ),
      );

      final opacity = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacity.opacity, 1.0);
    });

    testWidgets('does not invoke callback on tap when onTap is null',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RuleCard(rule: testRule, onTap: null),
          ),
        ),
      );

      await tester.tap(find.byType(RuleCard));
      await tester.pump();
      // No error means the tap was safely ignored
    });
  });
}
