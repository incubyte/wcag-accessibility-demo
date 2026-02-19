import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

void main() {
  group('Data Models', () {
    test('Principle stores id, number, name, description, and sections', () {
      final section = Section(
        id: 's1',
        number: '1.1',
        name: 'Text Alternatives',
        description: 'Provide text alternatives for non-text content.',
      );
      final principle = Principle(
        id: 'p1',
        number: 1,
        name: 'Perceivable',
        description: 'Information must be presentable to users.',
        sections: [section],
      );

      expect(principle.id, 'p1');
      expect(principle.number, 1);
      expect(principle.name, 'Perceivable');
      expect(principle.description, 'Information must be presentable to users.');
      expect(principle.sections.length, 1);
      expect(principle.sections.first.name, 'Text Alternatives');
    });

    test('Section stores id, number, name, description, and rules', () {
      final rule = Rule(
        id: 'r1',
        number: '1.1.1',
        name: 'Non-text Content',
        level: 'A',
        description: 'All non-text content has a text alternative.',
      );
      final section = Section(
        id: 's1',
        number: '1.1',
        name: 'Text Alternatives',
        description: 'Provide text alternatives.',
        rules: [rule],
      );

      expect(section.id, 's1');
      expect(section.number, '1.1');
      expect(section.name, 'Text Alternatives');
      expect(section.description, 'Provide text alternatives.');
      expect(section.rules.length, 1);
      expect(section.rules.first.name, 'Non-text Content');
    });

    test('Rule stores id, number, name, level, description, and scenarios', () {
      final scenario = DemoScenario(
        title: 'Image semanticLabel',
        badCode: 'Image.asset("img.png")',
        goodCode: 'Image.asset("img.png", semanticLabel: "Logo")',
        explanation: 'Screen readers need text alternatives.',
      );
      final rule = Rule(
        id: 'r1',
        number: '1.1.1',
        name: 'Non-text Content',
        level: 'A',
        description: 'All non-text content has a text alternative.',
        scenarios: [scenario],
      );

      expect(rule.id, 'r1');
      expect(rule.number, '1.1.1');
      expect(rule.name, 'Non-text Content');
      expect(rule.level, 'A');
      expect(rule.description, 'All non-text content has a text alternative.');
      expect(rule.scenarios.length, 1);
      expect(rule.scenarios.first.title, 'Image semanticLabel');
    });

    test('DemoScenario stores title, badCode, goodCode, and explanation', () {
      Widget badBuilder(BuildContext context) => const Text('bad');
      Widget goodBuilder(BuildContext context) => const Text('good');

      final scenario = DemoScenario(
        title: 'Image semanticLabel',
        badWidget: badBuilder,
        goodWidget: goodBuilder,
        badCode: 'Image.asset("img.png")',
        goodCode: 'Image.asset("img.png", semanticLabel: "Logo")',
        explanation: 'Screen readers need text alternatives.',
      );

      expect(scenario.title, 'Image semanticLabel');
      expect(scenario.badWidget, isNotNull);
      expect(scenario.goodWidget, isNotNull);
      expect(scenario.badCode, 'Image.asset("img.png")');
      expect(scenario.goodCode, 'Image.asset("img.png", semanticLabel: "Logo")');
      expect(scenario.explanation, 'Screen readers need text alternatives.');
    });
  });

  group('Edge Cases', () {
    test('Principle with empty sections list is valid', () {
      final principle = Principle(
        id: 'p1',
        number: 1,
        name: 'Perceivable',
        description: 'Test',
      );
      expect(principle.sections.isEmpty, isTrue);
    });

    test('Section with empty rules list is valid', () {
      final section = Section(
        id: 's1',
        number: '1.1',
        name: 'Text Alternatives',
        description: 'Test',
      );
      expect(section.rules.isEmpty, isTrue);
    });

    test('DemoScenario can have null badWidget and goodWidget', () {
      final scenario = DemoScenario(
        title: 'Test',
        badCode: 'bad',
        goodCode: 'good',
        explanation: 'test',
      );
      expect(scenario.badWidget, isNull);
      expect(scenario.goodWidget, isNull);
    });
  });
}
