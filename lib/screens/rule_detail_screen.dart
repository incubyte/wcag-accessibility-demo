import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/widgets/demo_scenario_block.dart';

class RuleDetailScreen extends StatelessWidget {
  final Rule rule;

  const RuleDetailScreen({super.key, required this.rule});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(rule.name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            rule.number,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Level ${rule.level}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ).wrapInRow(),
          const SizedBox(height: 12),
          Text(
            rule.description,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          ...rule.scenarios.map((scenario) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: DemoScenarioBlock(scenario: scenario),
              )),
        ],
      ),
    );
  }
}

extension _WidgetWrap on Widget {
  Widget wrapInRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [this],
    );
  }
}
