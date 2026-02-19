import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/principle_card.dart';

void main() {
  final testPrinciple = Principle(
    id: 'p1',
    number: 1,
    name: 'Perceivable',
    description: 'Information must be presentable to users.',
  );

  group('PrincipleCard', () {
    testWidgets('displays principle number, name, and description',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrincipleCard(
              principle: testPrinciple,
              enabled: true,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('1'), findsOneWidget);
      expect(find.text('Perceivable'), findsOneWidget);
      expect(find.text('Information must be presentable to users.'),
          findsOneWidget);
    });

    testWidgets('shows Coming Soon badge when disabled', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrincipleCard(
              principle: testPrinciple,
              enabled: false,
            ),
          ),
        ),
      );

      expect(find.text('Coming Soon'), findsOneWidget);
    });

    testWidgets('disabled PrincipleCard does not respond to taps',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrincipleCard(
              principle: testPrinciple,
              enabled: false,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PrincipleCard));
      expect(tapped, isFalse);
    });

    testWidgets('enabled PrincipleCard calls onTap when tapped',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrincipleCard(
              principle: testPrinciple,
              enabled: true,
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PrincipleCard));
      expect(tapped, isTrue);
    });
  });
}
