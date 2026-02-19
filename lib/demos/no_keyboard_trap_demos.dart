import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — bad: custom Stack overlay with no keyboard exit
class _BadTrappingDialog extends StatefulWidget {
  const _BadTrappingDialog();

  @override
  State<_BadTrappingDialog> createState() => _BadTrappingDialogState();
}

class _BadTrappingDialogState extends State<_BadTrappingDialog> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _visible = true),
          child: const Text('Open dialog'),
        ),
        if (_visible)
          Positioned.fill(
            child: Container(
              color: Colors.black54,
              child: Center(
                child: SizedBox(
                  width: 280,
                  child: ColoredBox(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'This dialog traps focus.',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 16),
                          // Focusable children exist but no keyboard exit path
                          TextButton(
                            onPressed: () {},
                            child: const Text('Option A'),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Option B'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Scenario 1 — good: showDialog with built-in Escape-to-dismiss
class _GoodDialog extends StatelessWidget {
  const _GoodDialog();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Accessible dialog'),
          content: const Text('Press Escape or tap outside to dismiss.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
      child: const Text('Open dialog'),
    );
  }
}

// Scenario 2 — bad: inline panel with no Escape handler
class _BadTrappingDropdown extends StatefulWidget {
  const _BadTrappingDropdown();

  @override
  State<_BadTrappingDropdown> createState() => _BadTrappingDropdownState();
}

class _BadTrappingDropdownState extends State<_BadTrappingDropdown> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _open = !_open),
          child: const Text('Choose option'),
        ),
        if (_open)
          // Tab cycles through these with no keyboard exit
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton(onPressed: () {}, child: const Text('Option 1')),
              TextButton(onPressed: () {}, child: const Text('Option 2')),
              TextButton(onPressed: () {}, child: const Text('Option 3')),
            ],
          ),
      ],
    );
  }
}

// Scenario 2 — good: inline panel with Escape-to-close and focus restoration
class _EscapeCloseIntent extends Intent {
  const _EscapeCloseIntent();
}

class _GoodDropdown extends StatefulWidget {
  const _GoodDropdown();

  @override
  State<_GoodDropdown> createState() => _GoodDropdownState();
}

class _GoodDropdownState extends State<_GoodDropdown> {
  bool _open = false;
  final FocusNode _triggerFocus = FocusNode();

  @override
  void dispose() {
    _triggerFocus.dispose();
    super.dispose();
  }

  void _close() {
    setState(() => _open = false);
    _triggerFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          focusNode: _triggerFocus,
          onPressed: () => setState(() => _open = !_open),
          child: const Text('Choose option'),
        ),
        if (_open)
          Shortcuts(
            shortcuts: const {
              SingleActivator(LogicalKeyboardKey.escape):
                  _EscapeCloseIntent(),
            },
            child: Actions(
              actions: {
                _EscapeCloseIntent: CallbackAction<_EscapeCloseIntent>(
                  onInvoke: (_) => _close(),
                ),
              },
              child: Focus(
                autofocus: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton(
                        onPressed: () {}, child: const Text('Option 1')),
                    TextButton(
                        onPressed: () {}, child: const Text('Option 2')),
                    TextButton(
                        onPressed: () {}, child: const Text('Option 3')),
                    TextButton(
                      onPressed: _close,
                      child: const Text('Close (or press Escape)'),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

final List<DemoScenario> noKeyboardTrapDemos = [
  DemoScenario(
    title: 'Dialog that traps focus',
    badWidget: (context) => const _BadTrappingDialog(),
    goodWidget: (context) => const _GoodDialog(),
    badCode: '''Stack(
  children: [
    ElevatedButton(
      onPressed: () => setState(() => _visible = true),
      child: Text('Open dialog'),
    ),
    if (_visible)
      Positioned.fill(
        child: Container(
          color: Colors.black54,
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('This dialog traps focus.'),
                  TextButton(onPressed: () {}, child: Text('Option A')),
                  TextButton(onPressed: () {}, child: Text('Option B')),
                ],
              ),
            ),
          ),
        ),
      ),
  ],
)''',
    goodCode: '''ElevatedButton(
  onPressed: () => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text('Accessible dialog'),
      content: Text('Press Escape or tap outside to dismiss.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Close'),
        ),
      ],
    ),
  ),
  child: Text('Open dialog'),
)''',
    explanation:
        'A manually constructed Stack overlay can trap keyboard focus with no '
        'exit path. showDialog wraps the dialog in a FocusTrap that still '
        'allows Escape-to-dismiss and properly restores focus to the trigger '
        'element when closed, satisfying WCAG 2.1.2.',
  ),
  DemoScenario(
    title: 'Custom dropdown that traps focus',
    badWidget: (context) => const _BadTrappingDropdown(),
    goodWidget: (context) => const _GoodDropdown(),
    badCode: '''Column(
  children: [
    ElevatedButton(
      onPressed: () => setState(() => _open = !_open),
      child: Text('Choose option'),
    ),
    if (_open)
      // Tab cycles endlessly — no keyboard exit
      Column(
        children: [
          TextButton(onPressed: () {}, child: Text('Option 1')),
          TextButton(onPressed: () {}, child: Text('Option 2')),
          TextButton(onPressed: () {}, child: Text('Option 3')),
        ],
      ),
  ],
)''',
    goodCode: '''Shortcuts(
  shortcuts: {
    SingleActivator(LogicalKeyboardKey.escape): EscapeCloseIntent(),
  },
  child: Actions(
    actions: {
      EscapeCloseIntent: CallbackAction<EscapeCloseIntent>(
        onInvoke: (_) => _close(),
      ),
    },
    child: Focus(
      autofocus: true,
      child: Column(
        children: [
          TextButton(onPressed: () {}, child: Text('Option 1')),
          TextButton(onPressed: () {}, child: Text('Option 2')),
          TextButton(onPressed: _close, child: Text('Close (or press Escape)')),
        ],
      ),
    ),
  ),
)''',
    explanation:
        'A focus trap occurs when Tab cycles through a widget set with no '
        'keyboard exit. Providing an Escape shortcut via Shortcuts/Actions '
        'that dismisses the panel and restores focus to the trigger '
        'satisfies WCAG 2.1.2 No Keyboard Trap.',
  ),
];
