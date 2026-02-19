import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Shake to undo
class _BadShakeUndo extends StatefulWidget {
  const _BadShakeUndo();
  @override
  State<_BadShakeUndo> createState() => _BadShakeUndoState();
}

class _BadShakeUndoState extends State<_BadShakeUndo> {
  String _status = 'Type something, then shake to undo.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        // Only motion path available — shake gesture simulated by button
        ElevatedButton(
          onPressed: () => setState(() => _status = 'Undone via shake.'),
          child: const Text('Simulate Shake'),
        ),
      ],
    );
  }
}

class _GoodShakeUndo extends StatefulWidget {
  const _GoodShakeUndo();
  @override
  State<_GoodShakeUndo> createState() => _GoodShakeUndoState();
}

class _GoodShakeUndoState extends State<_GoodShakeUndo> {
  String _status = 'Type something, then undo.';

  void _undo() => setState(() => _status = 'Undone.');

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Motion path (simulated)
            OutlinedButton(
              onPressed: _undo,
              child: const Text('Simulate Shake'),
            ),
            const SizedBox(width: 8),
            // Non-motion alternative — satisfies 2.5.4
            ElevatedButton(
              onPressed: _undo,
              child: const Text('Undo'),
            ),
          ],
        ),
      ],
    );
  }
}

// Scenario 2 — Tilt-to-scroll
class _BadTiltScroll extends StatefulWidget {
  const _BadTiltScroll();
  @override
  State<_BadTiltScroll> createState() => _BadTiltScrollState();
}

class _BadTiltScrollState extends State<_BadTiltScroll> {
  final ScrollController _scrollController = ScrollController();
  int _tiltCount = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _simulateTilt() {
    setState(() => _tiltCount++);
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        (_tiltCount * 40.0).clamp(0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 100,
          child: ListView.builder(
            controller: _scrollController,
            itemCount: 20,
            itemBuilder: (_, i) => ListTile(title: Text('Item ${i + 1}')),
          ),
        ),
        // Only motion path — no disable option
        ElevatedButton(
          onPressed: _simulateTilt,
          child: const Text('Simulate Tilt'),
        ),
      ],
    );
  }
}

class _GoodTiltScroll extends StatefulWidget {
  const _GoodTiltScroll();
  @override
  State<_GoodTiltScroll> createState() => _GoodTiltScrollState();
}

class _GoodTiltScrollState extends State<_GoodTiltScroll> {
  final ScrollController _scrollController = ScrollController();
  bool _tiltEnabled = true;
  int _tiltCount = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _simulateTilt() {
    if (!_tiltEnabled) return;
    setState(() => _tiltCount++);
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        (_tiltCount * 40.0).clamp(0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 100,
          child: ListView.builder(
            controller: _scrollController,
            itemCount: 20,
            itemBuilder: (_, i) => ListTile(title: Text('Item ${i + 1}')),
          ),
        ),
        ElevatedButton(
          onPressed: _simulateTilt,
          child: const Text('Simulate Tilt'),
        ),
        // Disable toggle — satisfies 2.5.4
        SwitchListTile(
          title: const Text('Enable tilt scrolling'),
          value: _tiltEnabled,
          onChanged: (val) => setState(() => _tiltEnabled = val),
        ),
      ],
    );
  }
}

final List<DemoScenario> motionActuationDemos = [
  DemoScenario(
    title: 'Shake to undo with no button alternative',
    badWidget: (context) => const _BadShakeUndo(),
    goodWidget: (context) => const _GoodShakeUndo(),
    badCode: '''// NOTE: This demo simulates a shake gesture using a button.
// A real implementation would use sensors_plus and listen to
// accelerometer events, then call the undo action when a shake is detected.
// Only a motion path exists — no non-motion alternative
ElevatedButton(
  onPressed: () => undoLastAction(), // simulates what shake would do
  child: Text('Simulate Shake'),
)''',
    goodCode: '''// NOTE: "Simulate Shake" represents the real shake gesture from sensors_plus.
// The "Undo" button provides the required non-motion alternative.
Row(children: [
  OutlinedButton(onPressed: _undo, child: Text('Simulate Shake')),
  ElevatedButton(onPressed: _undo, child: Text('Undo')),
])''',
    explanation:
        'WCAG 2.5.4 requires that functionality triggered by device motion '
        '(shaking, tilting) must also be operable through user interface components, '
        'and the motion response must be able to be disabled to prevent accidental '
        'activation. This demo simulates a shake gesture using a button — a real '
        'implementation would use a sensor plugin (e.g., sensors_plus) to listen for '
        'accelerometer events. Without a button alternative, users who mount their '
        'device on a wheelchair or tremor-affected users may inadvertently trigger '
        'or be unable to trigger the shake action. An "Undo" button provides the '
        'same function without requiring device motion.',
  ),
  DemoScenario(
    title: 'Motion-controlled scroll with no disable option',
    badWidget: (context) => const _BadTiltScroll(),
    goodWidget: (context) => const _GoodTiltScroll(),
    badCode: '''// NOTE: This demo simulates tilt input using a button.
// A real implementation would use sensors_plus to read gyroscope/accelerometer
// data and scroll proportionally to device tilt angle.
// No disable toggle — users cannot turn off motion-based scrolling
ElevatedButton(
  onPressed: _simulateTilt,
  child: Text('Simulate Tilt'),
)''',
    goodCode: '''// NOTE: "Simulate Tilt" represents real tilt input from sensors_plus.
// The SwitchListTile lets users disable motion-based scrolling entirely.
ElevatedButton(onPressed: _simulateTilt, child: Text('Simulate Tilt')),
SwitchListTile(
  title: Text('Enable tilt scrolling'),
  value: _tiltEnabled,
  onChanged: (val) => setState(() => _tiltEnabled = val),
)''',
    explanation:
        'WCAG 2.5.4 requires that motion-actuated features can be disabled to '
        'prevent accidental activation caused by involuntary movement. This demo '
        'simulates tilt-to-scroll using a button — a real implementation would '
        'use a sensor plugin (e.g., sensors_plus) to read gyroscope data. '
        'Users who experience tremors, or who mount their device on a fixed stand, '
        'may have involuntary device movement that constantly triggers tilt-based '
        'scrolling. A "Enable tilt scrolling" toggle allows these users to disable '
        'motion input completely. WCAG 2.5.4 also requires that the functionality '
        'remain available through a non-motion path — in this case, normal scroll '
        'gestures on the list are still available when tilt is disabled.',
  ),
];
