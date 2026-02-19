import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Auto-submit on field length
class _BadAutoSubmit extends StatefulWidget {
  const _BadAutoSubmit();
  @override
  State<_BadAutoSubmit> createState() => _BadAutoSubmitState();
}

class _BadAutoSubmitState extends State<_BadAutoSubmit> {
  String _status = 'Enter a 4-digit PIN to submit.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(labelText: 'PIN'),
          keyboardType: TextInputType.number,
          maxLength: 4,
          onChanged: (value) {
            if (value.length >= 4) {
              setState(() => _status = 'Submitted!');
            }
          },
        ),
      ],
    );
  }
}

class _GoodAutoSubmit extends StatefulWidget {
  const _GoodAutoSubmit();
  @override
  State<_GoodAutoSubmit> createState() => _GoodAutoSubmitState();
}

class _GoodAutoSubmitState extends State<_GoodAutoSubmit> {
  final TextEditingController _controller = TextEditingController();
  String _status = 'Enter a 4-digit PIN, then tap Submit.';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'PIN'),
          keyboardType: TextInputType.number,
          maxLength: 4,
          onChanged: (_) {}, // onChanged only updates local state
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => setState(() => _status = 'Submitted!'),
          child: const Text('Submit'),
        ),
      ],
    );
  }
}

// Scenario 2 — Selection change triggers navigation
class _BadSelectionChange extends StatefulWidget {
  const _BadSelectionChange();
  @override
  State<_BadSelectionChange> createState() => _BadSelectionChangeState();
}

class _BadSelectionChangeState extends State<_BadSelectionChange> {
  final List<String> _options = ['Settings', 'Profile', 'Notifications'];
  String? _selected;
  String _status = 'Select a section.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: _options
              .map(
                (option) => ChoiceChip(
                  label: Text(option),
                  selected: _selected == option,
                  onSelected: (_) => setState(() {
                    _selected = option;
                    _status = 'Navigated to $option!'; // immediate context change
                  }),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _GoodSelectionChange extends StatefulWidget {
  const _GoodSelectionChange();
  @override
  State<_GoodSelectionChange> createState() => _GoodSelectionChangeState();
}

class _GoodSelectionChangeState extends State<_GoodSelectionChange> {
  final List<String> _options = ['Settings', 'Profile', 'Notifications'];
  String? _selected;
  String _status = 'Select a section, then tap Continue.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: _options
              .map(
                (option) => ChoiceChip(
                  label: Text(option),
                  selected: _selected == option,
                  onSelected: (_) =>
                      setState(() => _selected = option), // only highlights
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _selected != null
              ? () => setState(() => _status = 'Navigated to $_selected!')
              : null,
          child: const Text('Continue'),
        ),
      ],
    );
  }
}

final List<DemoScenario> onInputDemos = [
  DemoScenario(
    title: 'Form auto-submits when a field reaches expected length',
    badWidget: (context) => const _BadAutoSubmit(),
    goodWidget: (context) => const _GoodAutoSubmit(),
    badCode: '''TextField(
  onChanged: (value) {
    if (value.length >= 4) submitForm(); // auto-submits on input!
  },
)''',
    goodCode: '''TextField(
  onChanged: (_) {}, // onChanged only updates local state
),
ElevatedButton(
  onPressed: () => submitForm(), // explicit activation required
  child: Text('Submit'),
)''',
    explanation:
        'WCAG 3.2.2 requires that changing the value of a user interface '
        'component does not automatically cause a change of context unless the user '
        'has been advised of the behaviour before using the component. Auto-submitting '
        'a form when a field reaches a certain length surprises users — especially '
        'those using a switch access device who may accidentally pass the threshold. '
        'The fix is to use onChanged only for real-time local state updates (showing '
        'character count, inline validation) and require an explicit button tap to '
        'trigger form submission or any navigation.',
  ),
  DemoScenario(
    title: 'Selection change triggers navigation',
    badWidget: (context) => const _BadSelectionChange(),
    goodWidget: (context) => const _GoodSelectionChange(),
    badCode: '''ChoiceChip(
  label: Text(option),
  selected: _selected == option,
  onSelected: (_) {
    _selected = option;
    navigateTo(option); // context change on selection!
  },
)''',
    goodCode: '''ChoiceChip(
  label: Text(option),
  selected: _selected == option,
  onSelected: (_) => setState(() => _selected = option), // only highlights
),
ElevatedButton(
  onPressed: _selected != null ? () => navigateTo(_selected!) : null,
  child: Text('Continue'),
)''',
    explanation:
        'WCAG 3.2.2 is violated when selecting a radio button, chip, or '
        'toggle immediately navigates to a new screen. Users who browse options with '
        'a screen reader or keyboard may select an option mid-way through exploring '
        'all choices, unexpectedly triggering navigation. The fix is to separate '
        'selection from activation: ChoiceChip.onSelected updates only the visual '
        'selection state, and a "Continue" button is required to commit the '
        'selection and advance. Disable the button when no option is selected '
        'to make the flow clear.',
  ),
];
