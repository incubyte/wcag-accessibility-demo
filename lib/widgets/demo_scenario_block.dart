import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/code_snippet_view.dart';

class DemoScenarioBlock extends StatelessWidget {
  final DemoScenario scenario;

  const DemoScenarioBlock({super.key, required this.scenario});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          scenario.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _PracticeBlock(
          label: 'Bad Practice',
          accentColor: Colors.red,
          widget: scenario.badWidget,
          code: scenario.badCode,
        ),
        const SizedBox(height: 12),
        _PracticeBlock(
          label: 'Good Practice',
          accentColor: Colors.green,
          widget: scenario.goodWidget,
          code: scenario.goodCode,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            scenario.explanation,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
        ),
      ],
    );
  }
}

class _PracticeBlock extends StatelessWidget {
  final String label;
  final Color accentColor;
  final WidgetBuilder? widget;
  final String code;

  const _PracticeBlock({
    required this.label,
    required this.accentColor,
    required this.widget,
    required this.code,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: accentColor.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: accentColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (widget != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Builder(builder: widget!),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: CodeSnippetView(code: code),
          ),
        ],
      ),
    );
  }
}
