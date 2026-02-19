import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/demos/error_identification_demos.dart';

void main() {
  group('Error Identification Demos', () {
    test('defines exactly 3 demo scenarios', () {
      expect(errorIdentificationDemos.length, 3);
    });

    test('all scenarios have non-null widget builders', () {
      for (final scenario in errorIdentificationDemos) {
        expect(scenario.badWidget, isNotNull,
            reason: '${scenario.title} badWidget should not be null');
        expect(scenario.goodWidget, isNotNull,
            reason: '${scenario.title} goodWidget should not be null');
      }
    });

    test('all scenarios have non-empty code and explanation', () {
      for (final scenario in errorIdentificationDemos) {
        expect(scenario.title.isNotEmpty, isTrue);
        expect(scenario.badCode.isNotEmpty, isTrue);
        expect(scenario.goodCode.isNotEmpty, isTrue);
        expect(scenario.explanation.isNotEmpty, isTrue);
      }
    });
  });
}
