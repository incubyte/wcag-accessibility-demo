import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/theme/app_theme.dart';

void main() {
  group('App Theme', () {
    test('appTheme uses Material 3', () {
      expect(appTheme.useMaterial3, isTrue);
    });

    test('appTheme has a ColorScheme derived from a seed color', () {
      expect(appTheme.colorScheme, isNotNull);
    });
  });
}
