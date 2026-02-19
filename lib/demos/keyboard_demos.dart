import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 2 — bad: drag-only custom slider
class _BadCustomSlider extends StatefulWidget {
  const _BadCustomSlider();

  @override
  State<_BadCustomSlider> createState() => _BadCustomSliderState();
}

class _BadCustomSliderState extends State<_BadCustomSlider> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _value = (_value + details.delta.dx / 200).clamp(0.0, 1.0);
        });
      },
      child: CustomPaint(
        size: const Size(double.infinity, 40),
        painter: _SliderPainter(_value),
      ),
    );
  }
}

class _SliderPainter extends CustomPainter {
  final double value;
  _SliderPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final trackPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      trackPaint,
    );
    canvas.drawCircle(
      Offset(size.width * value, size.height / 2),
      10,
      Paint()..color = Colors.blue,
    );
  }

  @override
  bool shouldRepaint(_SliderPainter old) => old.value != value;
}

// Scenario 2 — good: built-in Slider
class _GoodSlider extends StatefulWidget {
  const _GoodSlider();

  @override
  State<_GoodSlider> createState() => _GoodSliderState();
}

class _GoodSliderState extends State<_GoodSlider> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Slider(
          value: _value,
          onChanged: (v) => setState(() => _value = v),
        ),
        Text('Value: ${(_value * 100).round()}%'),
      ],
    );
  }
}

// Scenario 3 — bad: tap-only overlay
class _BadOverlay extends StatefulWidget {
  const _BadOverlay();

  @override
  State<_BadOverlay> createState() => _BadOverlayState();
}

class _BadOverlayState extends State<_BadOverlay> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _visible = true),
          child: const Text('Show overlay'),
        ),
        if (_visible)
          Positioned.fill(
            child: GestureDetector(
              onTap: () => setState(() => _visible = false),
              child: Container(
                color: Colors.black54,
                child: const Center(
                  child: ColoredBox(
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('Tap outside to dismiss'),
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

// Scenario 3 — good: CloseButton + Escape key shortcut
class _KeyboardDismissIntent extends Intent {
  const _KeyboardDismissIntent();
}

class _GoodOverlay extends StatefulWidget {
  const _GoodOverlay();

  @override
  State<_GoodOverlay> createState() => _GoodOverlayState();
}

class _GoodOverlayState extends State<_GoodOverlay> {
  bool _visible = false;

  void _dismiss() => setState(() => _visible = false);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _visible = true),
          child: const Text('Show overlay'),
        ),
        if (_visible)
          Positioned.fill(
            child: Shortcuts(
              shortcuts: const {
                SingleActivator(LogicalKeyboardKey.escape):
                    _KeyboardDismissIntent(),
              },
              child: Actions(
                actions: {
                  _KeyboardDismissIntent:
                      CallbackAction<_KeyboardDismissIntent>(
                    onInvoke: (_) => _dismiss(),
                  ),
                },
                child: Focus(
                  autofocus: true,
                  child: Container(
                    color: Colors.black54,
                    child: Center(
                      child: ColoredBox(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Press Escape or close button'),
                              CloseButton(onPressed: _dismiss),
                            ],
                          ),
                        ),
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

final List<DemoScenario> keyboardDemos = [
  DemoScenario(
    title: 'Custom widget not focusable',
    badWidget: (context) => GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          'Submit',
          style: TextStyle(color: Colors.white),
        ),
      ),
    ),
    goodWidget: (context) => ElevatedButton(
      onPressed: () {},
      child: const Text('Submit'),
    ),
    badCode: '''GestureDetector(
  onTap: () {},
  child: Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text('Submit', style: TextStyle(color: Colors.white)),
  ),
)''',
    goodCode: '''ElevatedButton(
  onPressed: () {},
  child: Text('Submit'),
)''',
    explanation:
        'GestureDetector wrapping a styled Container is not reachable via '
        'keyboard Tab navigation or assistive technology. ElevatedButton '
        'participates in focus traversal automatically and is announced as '
        'a button to screen readers.',
  ),
  DemoScenario(
    title: 'Custom slider without keyboard support',
    badWidget: (context) => const _BadCustomSlider(),
    goodWidget: (context) => const _GoodSlider(),
    badCode: '''GestureDetector(
  onPanUpdate: (details) {
    setState(() {
      _value = (_value + details.delta.dx / 200).clamp(0.0, 1.0);
    });
  },
  child: CustomPaint(
    size: Size(double.infinity, 40),
    painter: SliderPainter(_value),
  ),
)''',
    goodCode: '''Slider(
  value: _value,
  onChanged: (v) => setState(() => _value = v),
)''',
    explanation:
        'GestureDetector + CustomPaint only responds to pointer and drag '
        'gestures. Flutter\'s built-in Slider widget receives focus and '
        'responds to arrow keys and page keys out of the box, making it '
        'accessible to keyboard-only users.',
  ),
  DemoScenario(
    title: 'Dismissing an overlay with tap-only',
    badWidget: (context) => const _BadOverlay(),
    goodWidget: (context) => const _GoodOverlay(),
    badCode: '''Stack(
  children: [
    ElevatedButton(
      onPressed: () => setState(() => _visible = true),
      child: Text('Show overlay'),
    ),
    if (_visible)
      Positioned.fill(
        child: GestureDetector(
          onTap: () => setState(() => _visible = false),
          child: Container(
            color: Colors.black54,
            child: Center(child: Text('Tap outside to dismiss')),
          ),
        ),
      ),
  ],
)''',
    goodCode: '''Shortcuts(
  shortcuts: {
    SingleActivator(LogicalKeyboardKey.escape): KeyboardDismissIntent(),
  },
  child: Actions(
    actions: {
      KeyboardDismissIntent: CallbackAction<KeyboardDismissIntent>(
        onInvoke: (_) => _dismiss(),
      ),
    },
    child: Focus(
      autofocus: true,
      child: Container(
        color: Colors.black54,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Press Escape or close button'),
              CloseButton(onPressed: _dismiss),
            ],
          ),
        ),
      ),
    ),
  ),
)''',
    explanation:
        'An overlay dismissible only by tapping outside is inaccessible to '
        'keyboard users. Adding an explicit CloseButton in the focus order '
        'and an Escape key shortcut via Shortcuts/Actions provides keyboard-'
        'accessible dismissal that satisfies WCAG 2.1.1.',
  ),
];
