import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/section_card.dart';

void main() {
  final testSection = Section(
    id: 's1',
    number: '1.1',
    name: 'Text Alternatives',
    description: 'Provide text alternatives for non-text content.',
  );

  group('SectionCard', () {
    testWidgets('displays section number, name, and description',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SectionCard(
              section: testSection,
              enabled: true,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('1.1'), findsOneWidget);
      expect(find.text('Text Alternatives'), findsOneWidget);
      expect(find.text('Provide text alternatives for non-text content.'),
          findsOneWidget);
    });

    testWidgets('shows Coming Soon badge when disabled', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SectionCard(
              section: testSection,
              enabled: false,
            ),
          ),
        ),
      );

      expect(find.text('Coming Soon'), findsOneWidget);
    });

    testWidgets('disabled SectionCard does not respond to taps',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SectionCard(
              section: testSection,
              enabled: false,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(SectionCard));
      expect(tapped, isFalse);
    });

    testWidgets('enabled SectionCard calls onTap when tapped',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SectionCard(
              section: testSection,
              enabled: true,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(SectionCard));
      expect(tapped, isTrue);
    });
  });
}
