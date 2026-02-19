import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/wcag_data.dart';

void main() {
  group('WCAG Data Registry', () {
    test('wcagPrinciples contains exactly 4 principles', () {
      expect(wcagPrinciples.length, 4);
    });

    test('Principle 1 is Perceivable with 4 sections', () {
      final p1 = wcagPrinciples[0];
      expect(p1.number, 1);
      expect(p1.name, 'Perceivable');
      expect(p1.sections.length, 4);
      expect(p1.sections[0].name, 'Text Alternatives');
      expect(p1.sections[1].name, 'Time-based Media');
      expect(p1.sections[2].name, 'Adaptable');
      expect(p1.sections[3].name, 'Distinguishable');
    });

    test('Principle 2 is Operable with 5 sections', () {
      final p2 = wcagPrinciples[1];
      expect(p2.number, 2);
      expect(p2.name, 'Operable');
      expect(p2.sections.length, 5);
    });

    test('Principle 3 is Understandable with 3 sections', () {
      final p3 = wcagPrinciples[2];
      expect(p3.number, 3);
      expect(p3.name, 'Understandable');
      expect(p3.sections.length, 3);
    });

    test('Principle 4 is Robust with 1 section', () {
      final p4 = wcagPrinciples[3];
      expect(p4.number, 4);
      expect(p4.name, 'Robust');
      expect(p4.sections.length, 1);
      expect(p4.sections[0].name, 'Compatible');
    });

    test('Rule 1.1.1 has 4 demo scenarios wired', () {
      final rule = wcagPrinciples[0].sections[0].rules[0];
      expect(rule.number, '1.1.1');
      expect(rule.scenarios.length, greaterThanOrEqualTo(4));
    });

    test('Section 1.3 Adaptable has rules 1.3.1, 1.3.2, and 1.3.3 with demos',
        () {
      final section = wcagPrinciples[0].sections[2];
      expect(section.number, '1.3');
      expect(section.rules.length, 3);
      expect(section.rules[0].number, '1.3.1');
      expect(section.rules[0].name, 'Info and Relationships');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 3);
      expect(section.rules[1].number, '1.3.2');
      expect(section.rules[1].name, 'Meaningful Sequence');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '1.3.3');
      expect(section.rules[2].name, 'Sensory Characteristics');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 2);
    });

    test(
        'Section 1.2 Time-based Media has 3 placeholder rules with empty scenarios',
        () {
      final section = wcagPrinciples[0].sections[1];
      expect(section.number, '1.2');
      expect(section.rules.length, 3);
      expect(section.rules[0].number, '1.2.1');
      expect(section.rules[0].scenarios.isEmpty, isTrue);
      expect(section.rules[1].number, '1.2.2');
      expect(section.rules[1].scenarios.isEmpty, isTrue);
      expect(section.rules[2].number, '1.2.3');
      expect(section.rules[2].scenarios.isEmpty, isTrue);
      for (final rule in section.rules) {
        expect(rule.description.isNotEmpty, isTrue);
      }
    });

    test(
        'Section 1.4 Distinguishable has rule 1.4.1 with demos and rule 1.4.2 as placeholder',
        () {
      final section = wcagPrinciples[0].sections[3];
      expect(section.number, '1.4');
      expect(section.rules.length, 2);
      expect(section.rules[0].number, '1.4.1');
      expect(section.rules[0].name, 'Use of Color');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 3);
      expect(section.rules[1].number, '1.4.2');
      expect(section.rules[1].name, 'Audio Control');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.isEmpty, isTrue);
      expect(section.rules[1].description.isNotEmpty, isTrue);
    });

    test('rule 1.4.2 Audio Control description explains not applicable', () {
      final rule = wcagPrinciples[0].sections[3].rules[1];
      final descLower = rule.description.toLowerCase();
      expect(descLower.contains('not') || descLower.contains('cannot'), isTrue);
    });

    test(
        'Section 2.1 Keyboard Accessible has rules 2.1.1, 2.1.2, and 2.1.4 with demos',
        () {
      final section = wcagPrinciples[1].sections[0];
      expect(section.number, '2.1');
      expect(section.rules.length, 3);
      expect(section.rules[0].number, '2.1.1');
      expect(section.rules[0].name, 'Keyboard');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 3);
      expect(section.rules[1].number, '2.1.2');
      expect(section.rules[1].name, 'No Keyboard Trap');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '2.1.4');
      expect(section.rules[2].name, 'Character Key Shortcuts');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 2);
    });

    test('Section 2.1 total scenario count across all rules is 7', () {
      final rules = wcagPrinciples[1].sections[0].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 7);
    });

    test('Section 2.2 Enough Time has rules 2.2.1 and 2.2.2 with demos', () {
      final section = wcagPrinciples[1].sections[1];
      expect(section.number, '2.2');
      expect(section.rules.length, 2);
      expect(section.rules[0].number, '2.2.1');
      expect(section.rules[0].name, 'Timing Adjustable');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 2);
      expect(section.rules[1].number, '2.2.2');
      expect(section.rules[1].name, 'Pause, Stop, Hide');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
    });

    test('Section 2.2 total scenario count across all rules is 4', () {
      final rules = wcagPrinciples[1].sections[1].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 4);
    });

    test(
        'Section 2.3 Seizures and Physical Reactions has rule 2.3.1 with 2 scenarios',
        () {
      final section = wcagPrinciples[1].sections[2];
      expect(section.number, '2.3');
      expect(section.rules.length, 1);
      expect(section.rules[0].number, '2.3.1');
      expect(section.rules[0].name, 'Three Flashes or Below Threshold');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 2);
    });

    test('Section 2.4 Navigable has rules 2.4.1, 2.4.2, 2.4.3, and 2.4.4 with demos',
        () {
      final section = wcagPrinciples[1].sections[3];
      expect(section.number, '2.4');
      expect(section.rules.length, 4);
      expect(section.rules[0].number, '2.4.1');
      expect(section.rules[0].name, 'Bypass Blocks');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 2);
      expect(section.rules[1].number, '2.4.2');
      expect(section.rules[1].name, 'Page Titled');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '2.4.3');
      expect(section.rules[2].name, 'Focus Order');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 3);
      expect(section.rules[3].number, '2.4.4');
      expect(section.rules[3].name, 'Link Purpose (In Context)');
      expect(section.rules[3].level, 'A');
      expect(section.rules[3].scenarios.length, 2);
    });

    test('Section 2.4 total scenario count across all 4 rules is 9', () {
      final rules = wcagPrinciples[1].sections[3].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 9);
    });

    test(
        'Section 2.5 Input Modalities has rules 2.5.1, 2.5.2, 2.5.3, and 2.5.4 with demos',
        () {
      final section = wcagPrinciples[1].sections[4];
      expect(section.number, '2.5');
      expect(section.rules.length, 4);
      expect(section.rules[0].number, '2.5.1');
      expect(section.rules[0].name, 'Pointer Gestures');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 2);
      expect(section.rules[1].number, '2.5.2');
      expect(section.rules[1].name, 'Pointer Cancellation');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '2.5.3');
      expect(section.rules[2].name, 'Label in Name');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 2);
      expect(section.rules[3].number, '2.5.4');
      expect(section.rules[3].name, 'Motion Actuation');
      expect(section.rules[3].level, 'A');
      expect(section.rules[3].scenarios.length, 2);
    });

    test('Section 2.5 total scenario count across all 4 rules is 8', () {
      final rules = wcagPrinciples[1].sections[4].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 8);
    });

    test('Section 3.1 Readable has rule 3.1.1 with 1 scenario', () {
      final section = wcagPrinciples[2].sections[0];
      expect(section.number, '3.1');
      expect(section.name, 'Readable');
      expect(section.rules.length, 1);
      expect(section.rules[0].number, '3.1.1');
      expect(section.rules[0].name, 'Language of Page');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 1);
    });

    test(
        'Section 3.2 Predictable has rules 3.2.1, 3.2.2, and 3.2.6 with demos',
        () {
      final section = wcagPrinciples[2].sections[1];
      expect(section.number, '3.2');
      expect(section.name, 'Predictable');
      expect(section.rules.length, 3);
      expect(section.rules[0].number, '3.2.1');
      expect(section.rules[0].name, 'On Focus');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 2);
      expect(section.rules[1].number, '3.2.2');
      expect(section.rules[1].name, 'On Input');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '3.2.6');
      expect(section.rules[2].name, 'Consistent Help');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 2);
    });

    test('Section 3.2 total scenario count across all 3 rules is 6', () {
      final rules = wcagPrinciples[2].sections[1].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 6);
    });

    test(
        'Section 3.3 Input Assistance has rules 3.3.1, 3.3.2, and 3.3.7 with demos',
        () {
      final section = wcagPrinciples[2].sections[2];
      expect(section.number, '3.3');
      expect(section.name, 'Input Assistance');
      expect(section.rules.length, 3);
      expect(section.rules[0].number, '3.3.1');
      expect(section.rules[0].name, 'Error Identification');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 3);
      expect(section.rules[1].number, '3.3.2');
      expect(section.rules[1].name, 'Labels or Instructions');
      expect(section.rules[1].level, 'A');
      expect(section.rules[1].scenarios.length, 2);
      expect(section.rules[2].number, '3.3.7');
      expect(section.rules[2].name, 'Redundant Entry');
      expect(section.rules[2].level, 'A');
      expect(section.rules[2].scenarios.length, 2);
    });

    test('Section 3.3 total scenario count across all 3 rules is 7', () {
      final rules = wcagPrinciples[2].sections[2].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 7);
    });

    test('Section 4.1 Compatible has rule 4.1.2 with 4 scenarios', () {
      final section = wcagPrinciples[3].sections[0];
      expect(section.number, '4.1');
      expect(section.name, 'Compatible');
      expect(section.rules.length, 1);
      expect(section.rules[0].number, '4.1.2');
      expect(section.rules[0].name, 'Name, Role, Value');
      expect(section.rules[0].level, 'A');
      expect(section.rules[0].scenarios.length, 4);
    });

    test('Section 4.1 total scenario count is 4', () {
      final rules = wcagPrinciples[3].sections[0].rules;
      final total = rules.fold(0, (sum, r) => sum + r.scenarios.length);
      expect(total, 4);
    });
  });
}
