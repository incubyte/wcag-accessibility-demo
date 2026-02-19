import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — bad: bare single-key shortcut (no modifier)
class _SaveIntent extends Intent {
  const _SaveIntent();
}

class _BadBareShortcut extends StatefulWidget {
  const _BadBareShortcut();

  @override
  State<_BadBareShortcut> createState() => _BadBareShortcutState();
}

class _BadBareShortcutState extends State<_BadBareShortcut> {
  String _status = 'Not saved';

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const {
        // Bare 'S' key — conflicts with typing in text fields
        SingleActivator(LogicalKeyboardKey.keyS): _SaveIntent(),
      },
      child: Actions(
        actions: {
          _SaveIntent: CallbackAction<_SaveIntent>(
            onInvoke: (_) => setState(() => _status = 'Saved!'),
          ),
        },
        child: Focus(
          autofocus: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Press S to save — Status: $_status'),
              const SizedBox(height: 8),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Type here — pressing S triggers save',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Scenario 1 — good: modifier-key shortcut (Ctrl+S)
class _GoodModifierShortcut extends StatefulWidget {
  const _GoodModifierShortcut();

  @override
  State<_GoodModifierShortcut> createState() => _GoodModifierShortcutState();
}

class _GoodModifierShortcutState extends State<_GoodModifierShortcut> {
  String _status = 'Not saved';

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const {
        // Ctrl+S requires a modifier — no conflict with text input
        SingleActivator(LogicalKeyboardKey.keyS, control: true): _SaveIntent(),
      },
      child: Actions(
        actions: {
          _SaveIntent: CallbackAction<_SaveIntent>(
            onInvoke: (_) => setState(() => _status = 'Saved!'),
          ),
        },
        child: Focus(
          autofocus: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Press Ctrl+S to save — Status: $_status'),
              const SizedBox(height: 8),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Type here — Ctrl+S saves without interfering',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Scenario 2 — bad: shortcut with no disable toggle
class _BadNonDisableable extends StatefulWidget {
  const _BadNonDisableable();

  @override
  State<_BadNonDisableable> createState() => _BadNonDisableableState();
}

class _BadNonDisableableState extends State<_BadNonDisableable> {
  String _status = 'Not saved';

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.keyS, control: true): _SaveIntent(),
      },
      child: Actions(
        actions: {
          _SaveIntent: CallbackAction<_SaveIntent>(
            onInvoke: (_) => setState(() => _status = 'Saved!'),
          ),
        },
        child: Focus(
          autofocus: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Status: $_status'),
              const SizedBox(height: 8),
              // No toggle — shortcut cannot be disabled
              const Text('Ctrl+S shortcut is always active (cannot disable)'),
            ],
          ),
        ),
      ),
    );
  }
}

// Scenario 2 — good: shortcut gated by a user-controlled toggle
class _GoodDisableableShortcut extends StatefulWidget {
  const _GoodDisableableShortcut();

  @override
  State<_GoodDisableableShortcut> createState() =>
      _GoodDisableableShortcutState();
}

class _GoodDisableableShortcutState extends State<_GoodDisableableShortcut> {
  bool _shortcutsEnabled = true;
  String _status = 'Not saved';

  @override
  Widget build(BuildContext context) {
    final child = Focus(
      autofocus: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Status: $_status'),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Enable Ctrl+S shortcut'),
            value: _shortcutsEnabled,
            onChanged: (v) => setState(() => _shortcutsEnabled = v),
          ),
        ],
      ),
    );

    if (!_shortcutsEnabled) return child;

    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.keyS, control: true): _SaveIntent(),
      },
      child: Actions(
        actions: {
          _SaveIntent: CallbackAction<_SaveIntent>(
            onInvoke: (_) => setState(() => _status = 'Saved!'),
          ),
        },
        child: child,
      ),
    );
  }
}

final List<DemoScenario> characterKeyShortcutsDemos = [
  DemoScenario(
    title: 'Single character shortcut without modifier',
    badWidget: (context) => const _BadBareShortcut(),
    goodWidget: (context) => const _GoodModifierShortcut(),
    badCode: '''Shortcuts(
  shortcuts: {
    // Bare 'S' — fires when typing, conflicting with text input
    SingleActivator(LogicalKeyboardKey.keyS): SaveIntent(),
  },
  child: Actions(
    actions: {
      SaveIntent: CallbackAction<SaveIntent>(
        onInvoke: (_) => setState(() => _status = 'Saved!'),
      ),
    },
    child: Focus(autofocus: true, child: ...),
  ),
)''',
    goodCode: '''Shortcuts(
  shortcuts: {
    // Ctrl+S — modifier required, no conflict with typing
    SingleActivator(LogicalKeyboardKey.keyS, control: true): SaveIntent(),
  },
  child: Actions(
    actions: {
      SaveIntent: CallbackAction<SaveIntent>(
        onInvoke: (_) => setState(() => _status = 'Saved!'),
      ),
    },
    child: Focus(autofocus: true, child: ...),
  ),
)''',
    explanation:
        'Single-character shortcuts (no modifier key) fire when users type '
        'in text fields, causing unintended actions for users who rely on '
        'keyboard input or speech-to-text. WCAG 2.1.4 requires that character '
        'key shortcuts either use a modifier key (Ctrl, Alt, Shift) or can '
        'be turned off or remapped.',
  ),
  DemoScenario(
    title: 'No ability to remap or disable shortcut',
    badWidget: (context) => const _BadNonDisableable(),
    goodWidget: (context) => const _GoodDisableableShortcut(),
    badCode: '''Shortcuts(
  shortcuts: {
    SingleActivator(LogicalKeyboardKey.keyS, control: true): SaveIntent(),
  },
  child: Actions(
    actions: {
      SaveIntent: CallbackAction<SaveIntent>(
        onInvoke: (_) => setState(() => _status = 'Saved!'),
      ),
    },
    // No toggle — shortcut is always active
    child: Focus(autofocus: true, child: Text('Shortcut always on')),
  ),
)''',
    goodCode: '''if (_shortcutsEnabled)
  return Shortcuts(
    shortcuts: {
      SingleActivator(LogicalKeyboardKey.keyS, control: true): SaveIntent(),
    },
    child: Actions(
      actions: {
        SaveIntent: CallbackAction<SaveIntent>(
          onInvoke: (_) => setState(() => _status = 'Saved!'),
        ),
      },
      child: SwitchListTile(
        title: Text('Enable Ctrl+S shortcut'),
        value: _shortcutsEnabled,
        onChanged: (v) => setState(() => _shortcutsEnabled = v),
      ),
    ),
  );
return SwitchListTile(...); // shortcut inactive when disabled''',
    explanation:
        'Users with speech input or custom keyboard layouts need the ability '
        'to turn off or remap single-key shortcuts. Wrapping the Shortcuts '
        'widget in a user-controlled toggle makes the shortcut disableable, '
        'satisfying the remappability requirement of WCAG 2.1.4.',
  ),
];
