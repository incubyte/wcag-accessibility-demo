import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 2 — good widget: SnackBar with Undo
class _GoodSendWithUndo extends StatefulWidget {
  const _GoodSendWithUndo();
  @override
  State<_GoodSendWithUndo> createState() => _GoodSendWithUndoState();
}

class _GoodSendWithUndoState extends State<_GoodSendWithUndo> {
  bool _sent = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_sent ? 'Message sent.' : 'Ready to send.'),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            setState(() => _sent = true);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Message sent'),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () => setState(() => _sent = false),
                ),
              ),
            );
          },
          child: const Text('Send'),
        ),
      ],
    );
  }
}

final List<DemoScenario> pointerCancellationDemos = [
  DemoScenario(
    title: 'Action fires on pointer down',
    badWidget: (context) => Listener(
      onPointerDown: (_) {
        // Action fires immediately on touch — user cannot cancel
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Action triggered on touch down!')),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.red.shade100,
        child: const Text('Touch me (fires on down)'),
      ),
    ),
    goodWidget: (context) => GestureDetector(
      onTap: () {
        // Action fires on pointer up (tap completion) — user can cancel by sliding away
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Action triggered on tap completion.')),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.green.shade100,
        child: const Text('Touch me (fires on up)'),
      ),
    ),
    badCode: '''// Fires on pointer down — no chance to cancel by lifting finger elsewhere
Listener(
  onPointerDown: (_) => triggerIrreversibleAction(),
  child: Container(child: Text('Touch me')),
)''',
    goodCode: '''// Fires on tap completion (pointer up) — user can cancel by sliding away
GestureDetector(
  onTap: () => triggerAction(),
  child: Container(child: Text('Touch me')),
)''',
    explanation:
        'WCAG 2.5.2 requires that the down-event of a pointer is not used to execute '
        'an action if the up-event can be used instead, unless an exception applies '
        '(e.g., the down-event is essential, like a piano key press). '
        'Firing an action on `onPointerDown` gives the user no escape — they cannot '
        'cancel by sliding their finger off the target before lifting. '
        'Using `GestureDetector.onTap` instead fires only when the pointer is lifted '
        'over the target, so a user who touches the wrong element can slide away to '
        'cancel without triggering the action.',
  ),
  DemoScenario(
    title: 'No undo for an irreversible action',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Compose your message here.'),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Message sent — cannot be recalled.')),
            );
          },
          child: const Text('Send'),
        ),
      ],
    ),
    goodWidget: (context) => const _GoodSendWithUndo(),
    badCode: '''// No recovery path — action commits immediately with no undo
ElevatedButton(
  onPressed: () => sendMessage(),
  child: Text('Send'),
)''',
    goodCode: '''// SnackBar with Undo gives user a window to reverse the action
ElevatedButton(
  onPressed: () {
    sendMessage();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Message sent'),
        action: SnackBarAction(label: 'Undo', onPressed: () => recallMessage()),
      ),
    );
  },
  child: Text('Send'),
)''',
    explanation:
        'WCAG 2.5.2 requires that actions be reversible, confirmable, or '
        'completable only on pointer up. When an action is irreversible (like '
        'sending a message or deleting data), offering an "Undo" path via a '
        '`SnackBar` satisfies this requirement by allowing the user to reverse '
        'the action within a brief window. This is especially important for users '
        'who may accidentally activate a control due to motor impairments. '
        'The `SnackBar` pattern keeps the UI uncluttered while still providing '
        'a safety net for accidental activations.',
  ),
];
