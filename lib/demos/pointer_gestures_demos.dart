import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Pinch-to-zoom
class _BadPinchZoom extends StatefulWidget {
  const _BadPinchZoom();
  @override
  State<_BadPinchZoom> createState() => _BadPinchZoomState();
}

class _BadPinchZoomState extends State<_BadPinchZoom> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleUpdate: (details) => setState(() => _scale = details.scale.clamp(0.5, 3.0)),
      child: Center(
        child: Transform.scale(
          scale: _scale,
          child: const Icon(Icons.image, size: 64),
        ),
      ),
    );
  }
}

class _GoodPinchZoom extends StatefulWidget {
  const _GoodPinchZoom();
  @override
  State<_GoodPinchZoom> createState() => _GoodPinchZoomState();
}

class _GoodPinchZoomState extends State<_GoodPinchZoom> {
  double _scale = 1.0;

  void _adjust(double delta) {
    setState(() => _scale = (_scale + delta).clamp(0.5, 3.0));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onScaleUpdate: (details) =>
              setState(() => _scale = details.scale.clamp(0.5, 3.0)),
          child: Center(
            child: Transform.scale(
              scale: _scale,
              child: const Icon(Icons.image, size: 64),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              tooltip: 'Zoom out',
              onPressed: () => _adjust(-0.25),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: 'Zoom in',
              onPressed: () => _adjust(0.25),
            ),
          ],
        ),
      ],
    );
  }
}

// Scenario 2 — Swipe-to-delete
class _BadSwipeToDelete extends StatefulWidget {
  const _BadSwipeToDelete();
  @override
  State<_BadSwipeToDelete> createState() => _BadSwipeToDeleteState();
}

class _BadSwipeToDeleteState extends State<_BadSwipeToDelete> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _items.map((item) {
        return Dismissible(
          key: Key(item),
          onDismissed: (_) => setState(() => _items.remove(item)),
          background: Container(color: Colors.red, child: const Icon(Icons.delete, color: Colors.white)),
          child: ListTile(title: Text(item)),
        );
      }).toList(),
    );
  }
}

class _GoodSwipeToDelete extends StatefulWidget {
  const _GoodSwipeToDelete();
  @override
  State<_GoodSwipeToDelete> createState() => _GoodSwipeToDeleteState();
}

class _GoodSwipeToDeleteState extends State<_GoodSwipeToDelete> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _items.map((item) {
        return Dismissible(
          key: Key(item),
          onDismissed: (_) => setState(() => _items.remove(item)),
          background: Container(color: Colors.red, child: const Icon(Icons.delete, color: Colors.white)),
          child: ListTile(
            title: Text(item),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete $item',
              onPressed: () => setState(() => _items.remove(item)),
            ),
          ),
        );
      }).toList(),
    );
  }
}

final List<DemoScenario> pointerGesturesDemos = [
  DemoScenario(
    title: 'Pinch-to-zoom with no single-pointer alternative',
    badWidget: (context) => const _BadPinchZoom(),
    goodWidget: (context) => const _GoodPinchZoom(),
    badCode: '''// Multi-finger pinch is the only zoom control — inaccessible without two fingers
GestureDetector(
  onScaleUpdate: (details) => setState(() => _scale = details.scale),
  child: Transform.scale(scale: _scale, child: Icon(Icons.image, size: 64)),
)''',
    goodCode: '''// Pinch gesture kept, but + / − buttons provide a single-pointer path
GestureDetector(
  onScaleUpdate: (details) => setState(() => _scale = details.scale),
  child: Transform.scale(scale: _scale, child: Icon(Icons.image, size: 64)),
),
Row(children: [
  IconButton(icon: Icon(Icons.remove), tooltip: 'Zoom out', onPressed: () => _adjust(-0.25)),
  IconButton(icon: Icon(Icons.add),    tooltip: 'Zoom in',  onPressed: () => _adjust(0.25)),
])''',
    explanation:
        'WCAG 2.5.1 requires that any function using a multi-point gesture (like '
        'pinch-to-zoom) also be operable with a single pointer. Users with motor '
        'disabilities, or those using switch access or head pointers, cannot perform '
        'pinch gestures. Adding "Zoom in" and "Zoom out" buttons provides the same '
        'zoom capability through a single tap. The existing pinch gesture can remain '
        '— the requirement is that an alternative exists, not that the gesture is removed.',
  ),
  DemoScenario(
    title: 'Swipe-to-delete with no single-pointer alternative',
    badWidget: (context) => const _BadSwipeToDelete(),
    goodWidget: (context) => const _GoodSwipeToDelete(),
    badCode: '''// Swipe is the only delete path — users without fine motor control are blocked
Dismissible(
  key: Key(item),
  onDismissed: (_) => setState(() => items.remove(item)),
  child: ListTile(title: Text(item)),
)''',
    goodCode: '''// Swipe kept; delete IconButton in each row provides a single-pointer path
Dismissible(
  key: Key(item),
  onDismissed: (_) => setState(() => items.remove(item)),
  child: ListTile(
    title: Text(item),
    trailing: IconButton(
      icon: Icon(Icons.delete_outline),
      tooltip: 'Delete \$item',
      onPressed: () => setState(() => items.remove(item)),
    ),
  ),
)''',
    explanation:
        'WCAG 2.5.1 states that any functionality requiring a path-based gesture '
        '(like a swipe) must also be operable with a single pointer that does not '
        'require a specific path. A swipe-to-delete pattern excludes users who '
        'cannot perform directional gestures reliably. Adding a delete `IconButton` '
        'to each row gives every user a tap-based path to the same action. The '
        'Dismissible can remain — the rule only requires that an alternative exists.',
  ),
];
