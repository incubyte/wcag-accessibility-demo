import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Error shown by color only
class _BadColorOnlyError extends StatefulWidget {
  const _BadColorOnlyError();
  @override
  State<_BadColorOnlyError> createState() => _BadColorOnlyErrorState();
}

class _BadColorOnlyErrorState extends State<_BadColorOnlyError> {
  final TextEditingController _controller = TextEditingController();
  bool _hasError = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validate() {
    final valid = _controller.text.contains('@');
    setState(() => _hasError = !valid);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Email',
            // Error communicated by color only — no errorText
            enabledBorder: _hasError
                ? const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  )
                : null,
            focusedBorder: _hasError
                ? const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _validate,
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

class _GoodErrorWithText extends StatefulWidget {
  const _GoodErrorWithText();
  @override
  State<_GoodErrorWithText> createState() => _GoodErrorWithTextState();
}

class _GoodErrorWithTextState extends State<_GoodErrorWithText> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validate() {
    final valid = _controller.text.contains('@');
    setState(
      () => _errorText = valid ? null : 'Please enter a valid email address',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Email',
            errorText: _errorText, // error text in InputDecoration
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _validate,
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

// Scenario 2 — Error not announced as a live region
class _BadStaticErrorText extends StatefulWidget {
  const _BadStaticErrorText();
  @override
  State<_BadStaticErrorText> createState() => _BadStaticErrorTextState();
}

class _BadStaticErrorTextState extends State<_BadStaticErrorText> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validate() {
    final valid = _controller.text.contains('@');
    setState(() => _error = valid ? null : 'Error: Email is invalid');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        if (_error != null)
          Text(
            _error!,
            style: const TextStyle(color: Colors.red),
            // plain Text — not a live region, screen reader may not announce it
          ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _validate,
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

class _GoodLiveRegionError extends StatefulWidget {
  const _GoodLiveRegionError();
  @override
  State<_GoodLiveRegionError> createState() => _GoodLiveRegionErrorState();
}

class _GoodLiveRegionErrorState extends State<_GoodLiveRegionError> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validate() {
    final valid = _controller.text.contains('@');
    setState(() => _error = valid ? null : 'Error: Email is invalid');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        if (_error != null)
          Semantics(
            liveRegion: true, // announces to screen reader when it appears
            child: Text(
              _error!,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _validate,
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

// Scenario 3 — Vague error message
class _BadVagueError extends StatefulWidget {
  const _BadVagueError();
  @override
  State<_BadVagueError> createState() => _BadVagueErrorState();
}

class _BadVagueErrorState extends State<_BadVagueError> {
  final TextEditingController _controller = TextEditingController();
  bool _showError = false;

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
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        if (_showError)
          const Text('Error', style: TextStyle(color: Colors.red)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            final valid = _controller.text.contains('@');
            setState(() => _showError = !valid);
          },
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

class _GoodDescriptiveError extends StatefulWidget {
  const _GoodDescriptiveError();
  @override
  State<_GoodDescriptiveError> createState() => _GoodDescriptiveErrorState();
}

class _GoodDescriptiveErrorState extends State<_GoodDescriptiveError> {
  final TextEditingController _controller = TextEditingController();
  bool _showError = false;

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
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        if (_showError)
          const Text(
            'Email field: Please enter a valid email address '
            '(e.g., name@example.com)',
            style: TextStyle(color: Colors.red),
          ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            final valid = _controller.text.contains('@');
            setState(() => _showError = !valid);
          },
          child: const Text('Validate'),
        ),
      ],
    );
  }
}

final List<DemoScenario> errorIdentificationDemos = [
  DemoScenario(
    title: 'Error shown by color only',
    badWidget: (context) => const _BadColorOnlyError(),
    goodWidget: (context) => const _GoodErrorWithText(),
    badCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Email',
    // Red border only — no errorText
    enabledBorder: hasError
        ? OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 2),
          )
        : null,
  ),
)''',
    goodCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Email',
    errorText: hasError
        ? 'Please enter a valid email address'
        : null,
  ),
)''',
    explanation:
        'WCAG 3.3.1 requires that if an input error is automatically detected, '
        'the item that is in error is identified and the error is described to the '
        'user in text. Using only a red border to indicate an error fails users who '
        'are colour blind or using a screen reader — the visual colour change is '
        'invisible to them. Flutter\'s InputDecoration.errorText satisfies this rule '
        'by displaying a text description below the field and announcing it to '
        'assistive technologies.',
  ),
  DemoScenario(
    title: 'Error not announced as a live region',
    badWidget: (context) => const _BadStaticErrorText(),
    goodWidget: (context) => const _GoodLiveRegionError(),
    badCode: '''// Plain Text — not a live region
// Screen reader may not announce it when it appears
if (hasError)
  Text(
    'Error: Email is invalid',
    style: TextStyle(color: Colors.red),
  )''',
    goodCode: '''if (hasError)
  Semantics(
    liveRegion: true, // announces to screen reader when it appears
    child: Text(
      'Error: Email is invalid',
      style: TextStyle(color: Colors.red),
    ),
  )''',
    explanation:
        'WCAG 3.3.1 requires that errors are identified and described to the user. '
        'When an error appears dynamically after a validation action, a plain Text '
        'widget will not be announced by screen readers — the user has already moved '
        'past that part of the screen. Wrapping the error in '
        'Semantics(liveRegion: true) tells the accessibility service to announce '
        'the content as soon as it appears, regardless of where focus currently is. '
        'Note: InputDecoration.errorText automatically handles live region '
        'announcements — use it for field-level errors whenever possible.',
  ),
  DemoScenario(
    title: 'Vague error message',
    badWidget: (context) => const _BadVagueError(),
    goodWidget: (context) => const _GoodDescriptiveError(),
    badCode: '''// "Error" tells the user nothing useful
if (showError)
  Text('Error', style: TextStyle(color: Colors.red))''',
    goodCode: '''// Identifies the field and describes the problem with an example
if (showError)
  Text(
    'Email field: Please enter a valid email address '
    '(e.g., name@example.com)',
    style: TextStyle(color: Colors.red),
  )''',
    explanation:
        'WCAG 3.3.1 requires that errors are described to the user in text — '
        'but the description must be useful. A message like "Error" or "Invalid" '
        'tells the user nothing about which field failed or what correction is '
        'needed. A good error message names the field ("Email field:"), describes '
        'what is wrong ("Please enter a valid email address"), and where possible '
        'provides an example of correct input ("e.g., name@example.com"). '
        'This is especially important for users with cognitive disabilities who '
        'may not understand technical validation rules without clear guidance.',
  ),
];
