import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/main.dart';
import 'package:wcag_accessibility_demo/screens/dashboard_screen.dart';

void main() {
  testWidgets('app launches with Material 3 theme and DashboardScreen',
      (tester) async {
    await tester.pumpWidget(const WcagDemoApp());

    expect(find.byType(DashboardScreen), findsOneWidget);

    final materialApp =
        tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.useMaterial3, isTrue);
  });
}
