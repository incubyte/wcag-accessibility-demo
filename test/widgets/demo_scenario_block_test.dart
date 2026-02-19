import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/demo_scenario_block.dart';

void main() {
  group('DemoScenarioBlock', () {
    final testScenario = DemoScenario(
      title: 'Image semanticLabel',
      badWidget: (_) => const Text('Bad widget'),
      goodWidget: (_) => const Text('Good widget'),
      badCode: 'Image.asset("logo.png")',
      goodCode: 'Image.asset("logo.png", semanticLabel: "Company Logo")',
      explanation: 'Screen readers need text alternatives for images.',
    );

    testWidgets('displays scenario title', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DemoScenarioBlock(scenario: testScenario),
            ),
          ),
        ),
      );

      expect(find.text('Image semanticLabel'), findsOneWidget);
    });

    testWidgets('shows bad practice block with red accent', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DemoScenarioBlock(scenario: testScenario),
            ),
          ),
        ),
      );

      expect(find.text('Bad widget'), findsOneWidget);
      expect(find.text('Bad Practice'), findsOneWidget);
      expect(find.text('Image.asset("logo.png")'), findsOneWidget);
    });

    testWidgets('shows good practice block with green accent', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DemoScenarioBlock(scenario: testScenario),
            ),
          ),
        ),
      );

      expect(find.text('Good widget'), findsOneWidget);
      expect(find.text('Good Practice'), findsOneWidget);
      expect(
          find.text(
              'Image.asset("logo.png", semanticLabel: "Company Logo")'),
          findsOneWidget);
    });

    testWidgets('shows explanation text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: DemoScenarioBlock(scenario: testScenario),
            ),
          ),
        ),
      );

      expect(find.text('Screen readers need text alternatives for images.'),
          findsOneWidget);
    });
  });
}
