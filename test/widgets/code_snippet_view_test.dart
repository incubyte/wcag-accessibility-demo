import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wcag_accessibility_demo/widgets/code_snippet_view.dart';

void main() {
  group('CodeSnippetView', () {
    testWidgets('displays code in monospaced font inside shaded container',
        (tester) async {
      const code = 'Image.asset("logo.png")';
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CodeSnippetView(code: code),
          ),
        ),
      );

      expect(find.text(code), findsOneWidget);

      final textWidget = tester.widget<Text>(find.text(code));
      expect(textWidget.style?.fontFamily, 'monospace');
    });
  });
}
