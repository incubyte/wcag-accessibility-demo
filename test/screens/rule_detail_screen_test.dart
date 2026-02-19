import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/screens/rule_detail_screen.dart';

void main() {
  group('RuleDetailScreen', () {
    final testRule = Rule(
      id: 'r1',
      number: '1.1.1',
      name: 'Non-text Content',
      level: 'A',
      description:
          'All non-text content has a text alternative that serves the same purpose.',
      scenarios: [
        DemoScenario(
          title: 'Test Scenario',
          badWidget: (_) => const Text('Bad example'),
          goodWidget: (_) => const Text('Good example'),
          badCode: 'bad code here',
          goodCode: 'good code here',
          explanation: 'This is why it matters.',
        ),
      ],
    );

    testWidgets('displays rule number, name, level, and description',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: RuleDetailScreen(rule: testRule)),
      );

      expect(find.text('1.1.1'), findsOneWidget);
      expect(find.text('Non-text Content'), findsOneWidget);
      expect(find.textContaining('Level A'), findsOneWidget);
      expect(
          find.text(
              'All non-text content has a text alternative that serves the same purpose.'),
          findsOneWidget);
    });

    testWidgets('displays demo scenario with bad and good practice blocks',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: RuleDetailScreen(rule: testRule)),
      );

      expect(find.text('Test Scenario'), findsOneWidget);
      expect(find.text('Bad Practice'), findsOneWidget);
      expect(find.text('Good Practice'), findsOneWidget);
      expect(find.text('Bad example'), findsOneWidget);
      expect(find.text('Good example'), findsOneWidget);
      expect(find.text('bad code here'), findsOneWidget);
      expect(find.text('good code here'), findsOneWidget);
      expect(find.text('This is why it matters.'), findsOneWidget);
    });
  });
}
