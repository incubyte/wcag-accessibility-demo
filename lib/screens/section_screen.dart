import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/screens/rule_detail_screen.dart';
import 'package:wcag_accessibility_demo/widgets/rule_card.dart';

class SectionScreen extends StatelessWidget {
  final Section section;

  const SectionScreen({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(section.name),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: section.rules.length,
        itemBuilder: (context, index) {
          final rule = section.rules[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RuleCard(
              rule: rule,
              onTap: rule.scenarios.isEmpty
                  ? null
                  : () => _navigateToRuleDetail(context, rule),
            ),
          );
        },
      ),
    );
  }

  void _navigateToRuleDetail(BuildContext context, Rule rule) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RuleDetailScreen(rule: rule),
      ),
    );
  }
}
