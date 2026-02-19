import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/demos/language_of_page_demos.dart';

void main() {
  group('Language of Page Demos', () {
    test('defines exactly 1 demo scenario', () {
      expect(languageOfPageDemos.length, 1);
    });

    test('all scenarios have non-null widget builders', () {
      for (final scenario in languageOfPageDemos) {
        expect(scenario.badWidget, isNotNull,
            reason: '${scenario.title} badWidget should not be null');
        expect(scenario.goodWidget, isNotNull,
            reason: '${scenario.title} goodWidget should not be null');
      }
    });

    test('all scenarios have non-empty code and explanation', () {
      for (final scenario in languageOfPageDemos) {
        expect(scenario.title.isNotEmpty, isTrue);
        expect(scenario.badCode.isNotEmpty, isTrue);
        expect(scenario.goodCode.isNotEmpty, isTrue);
        expect(scenario.explanation.isNotEmpty, isTrue);
      }
    });
  });
}
