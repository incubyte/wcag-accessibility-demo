import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — bad: flashes at ~10Hz, well above the 3Hz WCAG threshold
class _BadFlashingWidget extends StatefulWidget {
  const _BadFlashingWidget();

  @override
  State<_BadFlashingWidget> createState() => _BadFlashingWidgetState();
}

class _BadFlashingWidgetState extends State<_BadFlashingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100), // 10 flashes/sec
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 80,
          height: 80,
          color: _controller.value > 0.5 ? Colors.red : Colors.transparent,
        );
      },
    );
  }
}

// Scenario 1 — good: flashes at ~2.5Hz, below the 3Hz WCAG threshold
class _GoodFlashingWidget extends StatefulWidget {
  const _GoodFlashingWidget();

  @override
  State<_GoodFlashingWidget> createState() => _GoodFlashingWidgetState();
}

class _GoodFlashingWidgetState extends State<_GoodFlashingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400), // 2.5 flashes/sec
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 80,
          height: 80,
          color: _controller.value > 0.5 ? Colors.red : Colors.transparent,
        );
      },
    );
  }
}

// Scenario 2 — bad: flashing alert that never checks disableAnimations
class _BadReducedMotionWidget extends StatefulWidget {
  const _BadReducedMotionWidget();

  @override
  State<_BadReducedMotionWidget> createState() =>
      _BadReducedMotionWidgetState();
}

class _BadReducedMotionWidgetState extends State<_BadReducedMotionWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Never reads MediaQuery.of(context).disableAnimations
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Icon(
          Icons.warning_amber,
          color: _controller.value > 0.5 ? Colors.orange : Colors.transparent,
          size: 48,
        );
      },
    );
  }
}

// Scenario 2 — good: flashing alert widget used when motion is enabled
// Motion-OK path — caller (goodWidget closure) has already checked disableAnimations
class _GoodFlashingAlertWidget extends StatefulWidget {
  const _GoodFlashingAlertWidget();

  @override
  State<_GoodFlashingAlertWidget> createState() =>
      _GoodFlashingAlertWidgetState();
}

class _GoodFlashingAlertWidgetState extends State<_GoodFlashingAlertWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Icon(
          Icons.warning_amber,
          color: _controller.value > 0.5 ? Colors.orange : Colors.transparent,
          size: 48,
        );
      },
    );
  }
}

final List<DemoScenario> threeFlashesDemos = [
  DemoScenario(
    title: 'Rapidly flashing widget',
    badWidget: (context) => const _BadFlashingWidget(),
    goodWidget: (context) => const _GoodFlashingWidget(),
    badCode: '''_controller = AnimationController(
  vsync: this,
  duration: Duration(milliseconds: 100), // 10 flashes/sec
);
_controller.repeat();

// AnimatedBuilder toggles red <-> transparent on every tick''',
    goodCode: '''_controller = AnimationController(
  vsync: this,
  duration: Duration(milliseconds: 400), // 2.5 flashes/sec — below 3Hz
);
_controller.repeat();

// Same AnimatedBuilder — only the duration changes''',
    explanation:
        'WCAG 2.3.1 prohibits content that flashes more than 3 times per '
        'second in a large enough area, as rapid flashing can trigger '
        'photosensitive seizures. The bad widget fires at ~10Hz (100ms '
        'cycle). The good widget slows the cycle to 400ms (~2.5Hz), keeping '
        'it below the threshold. If your UI needs an attention-grabbing '
        'indicator, consider a slow pulse, a colour change, or a badge '
        'instead of rapid flashing.',
  ),
  DemoScenario(
    title: 'Ignoring reduced motion preference',
    badWidget: (context) => const _BadReducedMotionWidget(),
    goodWidget: (context) {
      if (MediaQuery.of(context).disableAnimations) {
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber, color: Colors.orange, size: 48),
            SizedBox(height: 8),
            Text('Alert: motion reduced'),
          ],
        );
      }
      return const _GoodFlashingAlertWidget();
    },
    badCode: '''// Never reads MediaQuery — always flashes regardless of user preference
_controller = AnimationController(
  vsync: this,
  duration: Duration(milliseconds: 300),
);
_controller.repeat();''',
    goodCode: '''// Check disableAnimations in the widget closure
goodWidget: (context) {
  if (MediaQuery.of(context).disableAnimations) {
    return Column(children: [
      Icon(Icons.warning_amber, color: Colors.orange),
      Text('Alert: motion reduced'),
    ]);
  }
  return const _FlashingAlertWidget(); // only shown when motion is OK
}''',
    explanation:
        'Flutter exposes the system-level "Reduce Motion" accessibility '
        'setting via `MediaQuery.of(context).disableAnimations`. The bad '
        'widget ignores this preference and always flashes. The good widget '
        'checks `disableAnimations` directly in the closure — when the user '
        'has opted out of motion, it returns a static icon and label '
        'instead. This respects WCAG 2.3.1 and the user\'s expressed '
        'preference, and it works for any animated widget, not just '
        'flashing ones.',
  ),
];
