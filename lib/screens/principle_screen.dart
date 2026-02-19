import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/screens/section_screen.dart';
import 'package:wcag_accessibility_demo/widgets/section_card.dart';

class PrincipleScreen extends StatelessWidget {
  final Principle principle;

  const PrincipleScreen({super.key, required this.principle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(principle.name),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: principle.sections.length,
        itemBuilder: (context, index) {
          final section = principle.sections[index];
          final isEnabled = section.rules.isNotEmpty;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SectionCard(
              section: section,
              enabled: isEnabled,
              onTap: () => _navigateToSection(context, section),
            ),
          );
        },
      ),
    );
  }

  void _navigateToSection(BuildContext context, Section section) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SectionScreen(section: section),
      ),
    );
  }
}
