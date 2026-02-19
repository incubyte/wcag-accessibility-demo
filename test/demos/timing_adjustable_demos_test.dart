import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/demos/timing_adjustable_demos.dart';

void main() {
  group('Timing Adjustable Demos', () {
    test('defines exactly 2 demo scenarios', () {
      expect(timingAdjustableDemos.length, 2);
    });

    test('all scenarios have non-null widget builders', () {
      for (final scenario in timingAdjustableDemos) {
        expect(scenario.badWidget, isNotNull,
            reason: '${scenario.title} badWidget should not be null');
        expect(scenario.goodWidget, isNotNull,
            reason: '${scenario.title} goodWidget should not be null');
      }
    });

    test('all scenarios have non-empty code and explanation', () {
      for (final scenario in timingAdjustableDemos) {
        expect(scenario.badCode.isNotEmpty, isTrue);
        expect(scenario.goodCode.isNotEmpty, isTrue);
        expect(scenario.explanation.isNotEmpty, isTrue);
      }
    });
  });
}
