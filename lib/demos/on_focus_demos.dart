import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Navigation triggered on focus
class _BadFocusNavigation extends StatefulWidget {
  const _BadFocusNavigation();
  @override
  State<_BadFocusNavigation> createState() => _BadFocusNavigationState();
}

class _BadFocusNavigationState extends State<_BadFocusNavigation> {
  String _status = 'Focus the button to trigger navigation.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Focus(
          onFocusChange: (hasFocus) {
            if (hasFocus) {
              setState(() => _status = 'Navigated!');
            }
          },
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Open Report'),
          ),
        ),
      ],
    );
  }
}

class _GoodFocusNavigation extends StatefulWidget {
  const _GoodFocusNavigation();
  @override
  State<_GoodFocusNavigation> createState() => _GoodFocusNavigationState();
}

class _GoodFocusNavigationState extends State<_GoodFocusNavigation> {
  String _status = 'Tap the button to navigate.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Focus(
          onFocusChange: (_) {}, // no side effects on focus change
          child: ElevatedButton(
            onPressed: () => setState(() => _status = 'Navigated!'),
            child: const Text('Open Report'),
          ),
        ),
      ],
    );
  }
}

// Scenario 2 — Dropdown expands on focus
class _BadDropdownOnFocus extends StatefulWidget {
  const _BadDropdownOnFocus();
  @override
  State<_BadDropdownOnFocus> createState() => _BadDropdownOnFocusState();
}

class _BadDropdownOnFocusState extends State<_BadDropdownOnFocus> {
  final FocusNode _focusNode = FocusNode();
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        setState(() => _expanded = true);
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          focusNode: _focusNode,
          onPressed: () {},
          child: const Text('Choose Option'),
        ),
        if (_expanded)
          Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                ListTile(title: Text('Option A')),
                ListTile(title: Text('Option B')),
                ListTile(title: Text('Option C')),
              ],
            ),
          )
        else
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Options hidden'),
          ),
      ],
    );
  }
}

class _GoodDropdownOnFocus extends StatefulWidget {
  const _GoodDropdownOnFocus();
  @override
  State<_GoodDropdownOnFocus> createState() => _GoodDropdownOnFocusState();
}

class _GoodDropdownOnFocusState extends State<_GoodDropdownOnFocus> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _expanded = !_expanded),
          child: const Text('Choose Option'),
        ),
        if (_expanded)
          Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                ListTile(title: Text('Option A')),
                ListTile(title: Text('Option B')),
                ListTile(title: Text('Option C')),
              ],
            ),
          )
        else
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Options hidden'),
          ),
      ],
    );
  }
}

final List<DemoScenario> onFocusDemos = [
  DemoScenario(
    title: 'Navigation triggered on focus',
    badWidget: (context) => const _BadFocusNavigation(),
    goodWidget: (context) => const _GoodFocusNavigation(),
    badCode: '''Focus(
  onFocusChange: (hasFocus) {
    if (hasFocus) navigateToReport(); // context change on focus!
  },
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Open Report'),
  ),
)''',
    goodCode: '''Focus(
  onFocusChange: (_) {}, // no side effects on focus
  child: ElevatedButton(
    onPressed: () => navigateToReport(), // only on explicit activation
    child: Text('Open Report'),
  ),
)''',
    explanation:
        'WCAG 3.2.1 requires that receiving focus on a component does not '
        'automatically cause a change of context. On mobile, "change of context" means '
        'triggering navigation or opening a dialog purely because a widget received '
        'focus. Attaching navigation logic to FocusNode.addListener or onFocusChange '
        'for the focus-gain event violates this rule. Users who tab through a form or '
        'swipe between focusable elements expect each element to be examinable before '
        'deciding to activate it. The fix is: receive focus without side effects — '
        'act only on an explicit user activation such as a tap or Enter keypress.',
  ),
  DemoScenario(
    title: 'Dropdown expands on focus',
    badWidget: (context) => const _BadDropdownOnFocus(),
    goodWidget: (context) => const _GoodDropdownOnFocus(),
    badCode: '''final FocusNode _focusNode = FocusNode();

@override
void initState() {
  super.initState();
  _focusNode.addListener(() {
    if (_focusNode.hasFocus) setState(() => _expanded = true); // bad!
  });
}

ElevatedButton(
  focusNode: _focusNode,
  onPressed: () {},
  child: Text('Choose Option'),
)''',
    goodCode: '''ElevatedButton(
  onPressed: () => setState(() => _expanded = !_expanded), // explicit tap
  child: Text('Choose Option'),
)''',
    explanation:
        'WCAG 3.2.1 is violated when a dropdown or overlay expands simply '
        'because its trigger received focus. This disorients users navigating with a '
        'keyboard or switch device — they cannot review the trigger label before the '
        'options appear. The good pattern only expands the dropdown in response to an '
        'explicit tap (onPressed) or Enter key activation, not to focus gain. '
        'FocusNode listeners should be reserved for visual highlight changes '
        '(e.g., showing a focus ring), never for context changes like opening overlays.',
  ),
];
