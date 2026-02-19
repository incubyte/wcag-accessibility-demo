import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/demos/motion_actuation_demos.dart';

void main() {
  group('Motion Actuation Demos', () {
    test('defines exactly 2 demo scenarios', () {
      expect(motionActuationDemos.length, 2);
    });

    test('all scenarios have non-null widget builders', () {
      for (final scenario in motionActuationDemos) {
        expect(scenario.badWidget, isNotNull,
            reason: '${scenario.title} badWidget should not be null');
        expect(scenario.goodWidget, isNotNull,
            reason: '${scenario.title} goodWidget should not be null');
      }
    });

    test('all scenarios have non-empty code and explanation', () {
      for (final scenario in motionActuationDemos) {
        expect(scenario.title.isNotEmpty, isTrue);
        expect(scenario.badCode.isNotEmpty, isTrue);
        expect(scenario.goodCode.isNotEmpty, isTrue);
        expect(scenario.explanation.isNotEmpty, isTrue);
      }
    });
  });
}
