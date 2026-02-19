import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Re-entering email across form steps
class _BadEmailReentry extends StatefulWidget {
  const _BadEmailReentry();
  @override
  State<_BadEmailReentry> createState() => _BadEmailReentryState();
}

class _BadEmailReentryState extends State<_BadEmailReentry> {
  final TextEditingController _step1Controller = TextEditingController();
  final TextEditingController _step2Controller = TextEditingController();
  int _step = 1;

  @override
  void dispose() {
    _step1Controller.dispose();
    _step2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Step $_step of 2',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (_step == 1) ...[
          TextField(
            controller: _step1Controller,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _step1Controller.text.isNotEmpty
                ? () => setState(() => _step = 2)
                : null,
            child: const Text('Next'),
          ),
        ] else ...[
          // Step 2 requires the user to type their email again
          TextField(
            controller: _step2Controller,
            decoration: const InputDecoration(
              labelText: 'Confirm email', // forces re-entry
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton(
                onPressed: () => setState(() => _step = 1),
                child: const Text('Back'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Submit'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _GoodEmailPrefilled extends StatefulWidget {
  const _GoodEmailPrefilled();
  @override
  State<_GoodEmailPrefilled> createState() => _GoodEmailPrefilledState();
}

class _GoodEmailPrefilledState extends State<_GoodEmailPrefilled> {
  final TextEditingController _step1Controller = TextEditingController();
  late TextEditingController _step2Controller;
  int _step = 1;

  @override
  void initState() {
    super.initState();
    _step2Controller = TextEditingController();
  }

  @override
  void dispose() {
    _step1Controller.dispose();
    _step2Controller.dispose();
    super.dispose();
  }

  void _goToStep2() {
    // Pre-fill step 2 from step 1 state
    _step2Controller.text = _step1Controller.text;
    setState(() => _step = 2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Step $_step of 2',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (_step == 1) ...[
          TextField(
            controller: _step1Controller,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _step1Controller.text.isNotEmpty ? _goToStep2 : null,
            child: const Text('Next'),
          ),
        ] else ...[
          // Step 2 pre-fills from step 1 — user can edit if needed
          TextField(
            controller: _step2Controller,
            decoration: const InputDecoration(
              labelText: 'Email (pre-filled from step 1)',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton(
                onPressed: () => setState(() => _step = 1),
                child: const Text('Back'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Submit'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

// Scenario 2 — Billing address duplicates shipping address
class _BadAddressDuplicate extends StatefulWidget {
  const _BadAddressDuplicate();
  @override
  State<_BadAddressDuplicate> createState() => _BadAddressDuplicateState();
}

class _BadAddressDuplicateState extends State<_BadAddressDuplicate> {
  final TextEditingController _shipStreet = TextEditingController();
  final TextEditingController _shipCity = TextEditingController();
  final TextEditingController _billStreet = TextEditingController();
  final TextEditingController _billCity = TextEditingController();

  @override
  void dispose() {
    _shipStreet.dispose();
    _shipCity.dispose();
    _billStreet.dispose();
    _billCity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Shipping Address',
              style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            controller: _shipStreet,
            decoration: const InputDecoration(labelText: 'Street'),
          ),
          TextField(
            controller: _shipCity,
            decoration: const InputDecoration(labelText: 'City'),
          ),
          const SizedBox(height: 12),
          const Text('Billing Address',
              style: TextStyle(fontWeight: FontWeight.bold)),
          // User must re-type the same address — no copy option
          TextField(
            controller: _billStreet,
            decoration: const InputDecoration(labelText: 'Street'),
          ),
          TextField(
            controller: _billCity,
            decoration: const InputDecoration(labelText: 'City'),
          ),
        ],
      ),
    );
  }
}

class _GoodAddressCopyOption extends StatefulWidget {
  const _GoodAddressCopyOption();
  @override
  State<_GoodAddressCopyOption> createState() =>
      _GoodAddressCopyOptionState();
}

class _GoodAddressCopyOptionState extends State<_GoodAddressCopyOption> {
  final TextEditingController _shipStreet = TextEditingController();
  final TextEditingController _shipCity = TextEditingController();
  final TextEditingController _billStreet = TextEditingController();
  final TextEditingController _billCity = TextEditingController();
  bool _sameAsShipping = false;

  @override
  void dispose() {
    _shipStreet.dispose();
    _shipCity.dispose();
    _billStreet.dispose();
    _billCity.dispose();
    super.dispose();
  }

  void _onSameAsShippingChanged(bool? value) {
    setState(() {
      _sameAsShipping = value ?? false;
      if (_sameAsShipping) {
        // Copy shipping values into billing fields
        _billStreet.text = _shipStreet.text;
        _billCity.text = _shipCity.text;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Shipping Address',
              style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            controller: _shipStreet,
            decoration: const InputDecoration(labelText: 'Street'),
          ),
          TextField(
            controller: _shipCity,
            decoration: const InputDecoration(labelText: 'City'),
          ),
          const SizedBox(height: 12),
          const Text('Billing Address',
              style: TextStyle(fontWeight: FontWeight.bold)),
          CheckboxListTile(
            title: const Text('Same as shipping address'),
            value: _sameAsShipping,
            onChanged: _onSameAsShippingChanged,
            contentPadding: EdgeInsets.zero,
          ),
          TextField(
            controller: _billStreet,
            enabled: !_sameAsShipping,
            decoration: const InputDecoration(labelText: 'Street'),
          ),
          TextField(
            controller: _billCity,
            enabled: !_sameAsShipping,
            decoration: const InputDecoration(labelText: 'City'),
          ),
        ],
      ),
    );
  }
}

final List<DemoScenario> redundantEntryDemos = [
  DemoScenario(
    title: 'Re-entering email across form steps',
    badWidget: (context) => const _BadEmailReentry(),
    goodWidget: (context) => const _GoodEmailPrefilled(),
    badCode: '''// Step 1 — user types their email
TextField(decoration: InputDecoration(labelText: 'Email'))

// Step 2 — forces the user to type it again
TextField(decoration: InputDecoration(labelText: 'Confirm email'))''',
    goodCode: '''// Step 1 — user types their email
TextField(controller: _step1Controller, ...)

// Step 2 — pre-filled from step 1 state, editable if needed
void _goToStep2() {
  _step2Controller.text = _step1Controller.text;
  setState(() => _step = 2);
}
TextField(
  controller: _step2Controller, // pre-filled
  decoration: InputDecoration(labelText: 'Email (pre-filled from step 1)'),
)''',
    explanation:
        'WCAG 3.3.7 (added in WCAG 2.2) requires that information previously '
        'entered by or provided to the user and required again in the same process '
        'is either auto-populated or available for the user to select. Requiring '
        'users to type the same email address twice in a multi-step form adds '
        'unnecessary cognitive and motor load — particularly for users with motor '
        'impairments, dyslexia, or memory difficulties. The fix is to carry the '
        'value from step 1 into step 2 using widget state, pre-filling the field '
        'while still allowing the user to edit it if needed.',
  ),
  DemoScenario(
    title: 'Billing address duplicates shipping address',
    badWidget: (context) => const _BadAddressDuplicate(),
    goodWidget: (context) => const _GoodAddressCopyOption(),
    badCode: '''// Shipping fields
TextField(labelText: 'Street')
TextField(labelText: 'City')

// Billing fields — user must re-type the same address
TextField(labelText: 'Street')  // no option to copy
TextField(labelText: 'City')''',
    goodCode: '''// Billing section — checkbox copies shipping values
CheckboxListTile(
  title: Text('Same as shipping address'),
  value: _sameAsShipping,
  onChanged: (val) {
    _sameAsShipping = val ?? false;
    if (_sameAsShipping) {
      _billStreet.text = _shipStreet.text;
      _billCity.text = _shipCity.text;
    }
  },
)
TextField(controller: _billStreet, enabled: !_sameAsShipping, ...)
TextField(controller: _billCity,   enabled: !_sameAsShipping, ...)''',
    explanation:
        'WCAG 3.3.7 is violated when a checkout form requires users to manually '
        're-enter a shipping address as a billing address when those addresses are '
        'often identical. A "Same as shipping address" CheckboxListTile solves this '
        'by copying the shipping values into the billing fields from widget state '
        'when checked, and disabling the billing fields to prevent accidental '
        'edits while the checkbox is active. This pattern is familiar to users and '
        'significantly reduces the input burden for users with motor or cognitive '
        'disabilities.',
  ),
];
