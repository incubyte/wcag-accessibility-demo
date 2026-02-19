import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Hint text with no persistent label (StatefulWidget to show disappearing hint)
class _BadHintOnly extends StatefulWidget {
  const _BadHintOnly();
  @override
  State<_BadHintOnly> createState() => _BadHintOnlyState();
}

class _BadHintOnlyState extends State<_BadHintOnly> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Note: type something to see the hint disappear',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            // hint text only — disappears when the user starts typing
            hintText: 'e.g., name@example.com',
          ),
        ),
      ],
    );
  }
}

class _GoodLabelWithHint extends StatefulWidget {
  const _GoodLabelWithHint();
  @override
  State<_GoodLabelWithHint> createState() => _GoodLabelWithHintState();
}

class _GoodLabelWithHintState extends State<_GoodLabelWithHint> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Note: labelText floats above the field when focused',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Email address', // persists above field while typing
            hintText: 'e.g., name@example.com',
          ),
        ),
      ],
    );
  }
}

final List<DemoScenario> labelsOrInstructionsDemos = [
  DemoScenario(
    title: 'TextField with hint text but no persistent label',
    badWidget: (context) => const _BadHintOnly(),
    goodWidget: (context) => const _GoodLabelWithHint(),
    badCode: '''TextField(
  decoration: InputDecoration(
    // hintText disappears as soon as the user starts typing
    hintText: 'e.g., name@example.com',
  ),
)''',
    goodCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Email address', // floats above field — always visible
    hintText: 'e.g., name@example.com',
  ),
)''',
    explanation:
        'WCAG 3.3.2 requires that labels or instructions are provided when '
        'content requires user input. Using hintText alone fails this rule because '
        'the hint disappears as soon as the user begins typing — at that point they '
        'can no longer see what the field is for without clearing their input. '
        'Using labelText provides a persistent label that floats above the field '
        'when focused or filled, always identifying the field. Combine labelText '
        'with hintText to give both the persistent label and an example format.',
  ),
  DemoScenario(
    title: 'Required field with no indication',
    badWidget: (context) => TextField(
      decoration: const InputDecoration(
        labelText: 'Phone number',
        // no required marker or helper text — user cannot tell this is required
      ),
    ),
    goodWidget: (context) => TextField(
      decoration: const InputDecoration(
        labelText: 'Phone number *', // asterisk signals required
        helperText: 'Required. Include country code.',
      ),
    ),
    badCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Phone number',
    // no required marker — user cannot tell this is mandatory
  ),
)''',
    goodCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Phone number *', // asterisk signals required
    helperText: 'Required. Include country code.',
  ),
)''',
    explanation:
        'WCAG 3.3.2 requires that instructions are provided to help users avoid '
        'and correct mistakes. When a field is required but not labelled as such, '
        'users do not know they must fill it in before submission — discovering the '
        'requirement only after a failed submit attempt adds unnecessary friction. '
        'Add an asterisk or "(required)" to the labelText and use helperText to '
        'provide format guidance (e.g., country code for phone numbers). This is '
        'especially helpful for users with cognitive or memory difficulties who '
        'benefit from seeing constraints before they start typing.',
  ),
];
