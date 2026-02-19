import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/data/wcag_data.dart';
import 'package:wcag_accessibility_demo/screens/principle_screen.dart';
import 'package:wcag_accessibility_demo/widgets/principle_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WCAG 2.2 Accessibility Demo'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wcagPrinciples.length,
        itemBuilder: (context, index) {
          final principle = wcagPrinciples[index];
          final isEnabled = principle.sections.any((section) => section.rules.isNotEmpty);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PrincipleCard(
              principle: principle,
              enabled: isEnabled,
              onTap: () => _navigateToPrinciple(context, principle),
            ),
          );
        },
      ),
    );
  }

  void _navigateToPrinciple(BuildContext context, Principle principle) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PrincipleScreen(principle: principle),
      ),
    );
  }
}
