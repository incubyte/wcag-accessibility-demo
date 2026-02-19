import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Custom button without semantics
class _BadCustomButton extends StatefulWidget {
  const _BadCustomButton();
  @override
  State<_BadCustomButton> createState() => _BadCustomButtonState();
}

class _BadCustomButtonState extends State<_BadCustomButton> {
  String _status = 'Not activated';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => setState(() => _status = 'Saved!'),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            // No Semantics — screen reader does not know this is a button
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}

class _GoodCustomButton extends StatefulWidget {
  const _GoodCustomButton();
  @override
  State<_GoodCustomButton> createState() => _GoodCustomButtonState();
}

class _GoodCustomButtonState extends State<_GoodCustomButton> {
  String _status = 'Not activated';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_status),
        const SizedBox(height: 8),
        Semantics(
          button: true, // declares role
          label: 'Save', // provides accessible name
          child: GestureDetector(
            onTap: () => setState(() => _status = 'Saved!'),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Save',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Scenario 2 — Custom toggle without state exposed
class _BadCustomToggle extends StatefulWidget {
  const _BadCustomToggle();
  @override
  State<_BadCustomToggle> createState() => _BadCustomToggleState();
}

class _BadCustomToggleState extends State<_BadCustomToggle> {
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Dark mode'),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => setState(() => _isOn = !_isOn),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 50,
            height: 26,
            decoration: BoxDecoration(
              color: _isOn ? Colors.green : Colors.grey,
              borderRadius: BorderRadius.circular(13),
            ),
            // No Semantics(toggled:) — screen reader cannot tell if on or off
            child: Align(
              alignment:
                  _isOn ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GoodCustomToggle extends StatefulWidget {
  const _GoodCustomToggle();
  @override
  State<_GoodCustomToggle> createState() => _GoodCustomToggleState();
}

class _GoodCustomToggleState extends State<_GoodCustomToggle> {
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Dark mode'),
        const SizedBox(width: 12),
        Semantics(
          toggled: _isOn, // exposes current on/off state
          label: 'Dark mode',
          child: GestureDetector(
            onTap: () => setState(() => _isOn = !_isOn),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 50,
              height: 26,
              decoration: BoxDecoration(
                color: _isOn ? Colors.green : Colors.grey,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Align(
                alignment:
                    _isOn ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 22,
                  height: 22,
                  margin: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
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

// Scenario 3 — Custom slider without value exposed
class _BadCustomSlider extends StatefulWidget {
  const _BadCustomSlider();
  @override
  State<_BadCustomSlider> createState() => _BadCustomSliderState();
}

class _BadCustomSliderState extends State<_BadCustomSlider> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Volume: ${(_value * 100).round()}%'),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            return GestureDetector(
              onHorizontalDragUpdate: (details) {
                final newValue =
                    (_value + details.delta.dx / constraints.maxWidth)
                        .clamp(0.0, 1.0);
                setState(() => _value = newValue);
              },
              child: Container(
                height: 32,
                alignment: Alignment.centerLeft,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 4,
                      color: Colors.grey[300],
                    ),
                    FractionallySizedBox(
                      widthFactor: _value,
                      child: Container(height: 4, color: Colors.blue),
                    ),
                    // No Semantics — value not exposed to assistive technology
                    Positioned(
                      left: (_value *
                              (constraints.maxWidth - 20))
                          .clamp(0.0, constraints.maxWidth - 20),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _GoodCustomSlider extends StatefulWidget {
  const _GoodCustomSlider();
  @override
  State<_GoodCustomSlider> createState() => _GoodCustomSliderState();
}

class _GoodCustomSliderState extends State<_GoodCustomSlider> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Volume: ${(_value * 100).round()}%'),
        const SizedBox(height: 8),
        // Flutter's Slider has built-in semantics: role, current value,
        // min, max, and increase/decrease actions
        Slider(
          value: _value,
          onChanged: (v) => setState(() => _value = v),
          semanticFormatterCallback: (v) => '${(v * 100).round()}%',
        ),
      ],
    );
  }
}

// Scenario 4 — Custom checkbox without checked state exposed
class _BadCustomCheckbox extends StatefulWidget {
  const _BadCustomCheckbox();
  @override
  State<_BadCustomCheckbox> createState() => _BadCustomCheckboxState();
}

class _BadCustomCheckboxState extends State<_BadCustomCheckbox> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isChecked = !_isChecked),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _isChecked ? Icons.check_box : Icons.check_box_outline_blank,
          ),
          const SizedBox(width: 8),
          // No Semantics(checked:) — screen reader announces icon name,
          // not the checked/unchecked state
          const Text('Agree to terms'),
        ],
      ),
    );
  }
}

class _GoodCustomCheckbox extends StatefulWidget {
  const _GoodCustomCheckbox();
  @override
  State<_GoodCustomCheckbox> createState() => _GoodCustomCheckboxState();
}

class _GoodCustomCheckboxState extends State<_GoodCustomCheckbox> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: _isChecked, // exposes checked/unchecked state
      label: 'Agree to terms',
      child: GestureDetector(
        onTap: () => setState(() => _isChecked = !_isChecked),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _isChecked ? Icons.check_box : Icons.check_box_outline_blank,
            ),
            const SizedBox(width: 8),
            const Text('Agree to terms'),
          ],
        ),
      ),
    );
  }
}

final List<DemoScenario> nameRoleValueDemos = [
  DemoScenario(
    title: 'Custom button without semantic role',
    badWidget: (context) => const _BadCustomButton(),
    goodWidget: (context) => const _GoodCustomButton(),
    badCode: '''// No Semantics — screen reader announces nothing or reads "Save" as text
GestureDetector(
  onTap: () => saveData(),
  child: Container(
    decoration: BoxDecoration(color: Colors.blue, ...),
    child: Text('Save'),
  ),
)''',
    goodCode: '''Semantics(
  button: true, // declares role
  label: 'Save', // accessible name
  child: GestureDetector(
    onTap: () => saveData(),
    child: Container(
      decoration: BoxDecoration(color: Colors.blue, ...),
      child: Text('Save'),
    ),
  ),
)
// Or simply: ElevatedButton(onPressed: saveData, child: Text('Save'))''',
    explanation:
        'WCAG 4.1.2 requires that user interface components have a name, role, '
        'and value that can be programmatically determined. A custom tappable '
        'Container built with GestureDetector has no semantic role — a screen '
        'reader will not announce it as a button, so users cannot discover or '
        'activate it reliably. Adding Semantics(button: true, label: \'Save\') '
        'declares the role and accessible name to assistive technologies. The '
        'simplest solution is to use Flutter\'s built-in ElevatedButton, which '
        'provides the button role, focus, and keyboard support automatically.',
  ),
  DemoScenario(
    title: 'Custom toggle without state exposed',
    badWidget: (context) => const _BadCustomToggle(),
    goodWidget: (context) => const _GoodCustomToggle(),
    badCode: '''// AnimatedContainer toggle — state visible only visually
GestureDetector(
  onTap: () => setState(() => _isOn = !_isOn),
  child: AnimatedContainer(
    color: _isOn ? Colors.green : Colors.grey,
    // no Semantics(toggled:) — screen reader cannot tell if on or off
    child: thumb,
  ),
)''',
    goodCode: '''Semantics(
  toggled: _isOn, // announces "on" or "off" to screen reader
  label: 'Dark mode',
  child: GestureDetector(
    onTap: () => setState(() => _isOn = !_isOn),
    child: AnimatedContainer(
      color: _isOn ? Colors.green : Colors.grey,
      child: thumb,
    ),
  ),
)
// Or simply: Switch(value: _isOn, onChanged: (v) => setState(() => _isOn = v))''',
    explanation:
        'WCAG 4.1.2 requires that the current value (state) of user interface '
        'components be programmatically determinable. A custom toggle that changes '
        'colour to indicate on/off exposes its state visually but not semantically. '
        'Screen reader users hear only the label and no state — they cannot tell '
        'if dark mode is currently on or off without visual confirmation. Adding '
        'Semantics(toggled: _isOn, label: \'Dark mode\') makes the state audible. '
        'Flutter\'s built-in Switch widget handles this automatically.',
  ),
  DemoScenario(
    title: 'Custom slider without value exposed',
    badWidget: (context) => const _BadCustomSlider(),
    goodWidget: (context) => const _GoodCustomSlider(),
    badCode: '''// Custom drag slider — value shown on screen but not in semantics
GestureDetector(
  onHorizontalDragUpdate: (d) { ... update _value ... },
  child: Stack(children: [
    track, fill, thumb, // visual only
    // no Semantics — value, min, max not exposed
  ]),
)''',
    goodCode: '''// Flutter Slider has built-in semantics: value, min, max, role
Slider(
  value: _value,
  onChanged: (v) => setState(() => _value = v),
  semanticFormatterCallback: (v) => '\${(v * 100).round()}%',
)
// Or wrap custom slider:
// Semantics(slider: true, value: '\${(_value*100).round()}%',
//           increasedValue: '...', decreasedValue: '...', label: 'Volume')''',
    explanation:
        'WCAG 4.1.2 requires that range controls expose their current value, '
        'role, and increase/decrease actions to assistive technology. A custom '
        'drag slider that displays the value in a Text widget does not expose '
        'that value to the semantics tree — a screen reader user hears nothing '
        'about the current position or how to adjust it. Flutter\'s Slider widget '
        'provides full semantics automatically, including the current value '
        '(formatted via semanticFormatterCallback), the slider role, and '
        'increase/decrease gesture support. When building a custom range control, '
        'wrap it in Semantics with slider: true, value, increasedValue, and '
        'decreasedValue to meet this requirement.',
  ),
  DemoScenario(
    title: 'Custom checkbox without checked state exposed',
    badWidget: (context) => const _BadCustomCheckbox(),
    goodWidget: (context) => const _GoodCustomCheckbox(),
    badCode: '''// Custom checkbox — visual only, checked state not in semantics
GestureDetector(
  onTap: () => setState(() => _isChecked = !_isChecked),
  child: Row(children: [
    Icon(_isChecked ? Icons.check_box : Icons.check_box_outline_blank),
    // no Semantics(checked:) — screen reader reads icon name, not state
    Text('Agree to terms'),
  ]),
)''',
    goodCode: '''Semantics(
  checked: _isChecked, // announces "checked" or "unchecked"
  label: 'Agree to terms',
  child: GestureDetector(
    onTap: () => setState(() => _isChecked = !_isChecked),
    child: Row(children: [
      Icon(_isChecked ? Icons.check_box : Icons.check_box_outline_blank),
      Text('Agree to terms'),
    ]),
  ),
)
// Or simply: CheckboxListTile(value: _isChecked, title: Text('Agree to terms'))''',
    explanation:
        'WCAG 4.1.2 requires that the checked/unchecked state of a checkbox '
        'be programmatically determinable. A custom checkbox built with Icon and '
        'GestureDetector exposes only the icon name to the semantics tree — the '
        'screen reader might say "check box" or "check box outline blank" rather '
        'than "Agree to terms, checked". Adding Semantics(checked: _isChecked, '
        'label: \'Agree to terms\') ensures the screen reader announces the '
        'meaningful state. Flutter\'s built-in Checkbox and CheckboxListTile '
        'widgets handle this automatically and are the preferred solution.',
  ),
];
