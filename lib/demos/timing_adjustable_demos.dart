import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — bad: auto-logout with no warning
class _BadAutoLogout extends StatefulWidget {
  const _BadAutoLogout();

  @override
  State<_BadAutoLogout> createState() => _BadAutoLogoutState();
}

class _BadAutoLogoutState extends State<_BadAutoLogout> {
  Timer? _timer;
  bool _timedOut = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 30), () {
      setState(() => _timedOut = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_timedOut) {
      return const Center(child: Text('Session timed out'));
    }
    return const Center(child: Text('Your session is active'));
  }
}

// Scenario 1 — good: countdown with warning and extend option
class _GoodAutoLogout extends StatefulWidget {
  const _GoodAutoLogout();

  @override
  State<_GoodAutoLogout> createState() => _GoodAutoLogoutState();
}

class _GoodAutoLogoutState extends State<_GoodAutoLogout> {
  Timer? _countdownTimer;
  int _remaining = 30;
  bool _timedOut = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_remaining > 0) {
          _remaining--;
        } else {
          _timedOut = true;
          _countdownTimer?.cancel();
        }
      });
    });
  }

  void _extendSession() {
    _countdownTimer?.cancel();
    setState(() {
      _remaining = 30;
      _timedOut = false;
    });
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_timedOut) {
      return const Center(child: Text('Session timed out'));
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Session expires in $_remaining seconds'),
        if (_remaining <= 20)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Your session is about to expire!'),
                ElevatedButton(
                  onPressed: _extendSession,
                  child: const Text('Extend time'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// Scenario 2 — bad: OTP code expires with no warning or resend
class _BadOtpTimer extends StatefulWidget {
  const _BadOtpTimer();

  @override
  State<_BadOtpTimer> createState() => _BadOtpTimerState();
}

class _BadOtpTimerState extends State<_BadOtpTimer> {
  Timer? _timer;
  int _remaining = 30;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_remaining > 0) _remaining--;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_remaining == 0) {
      return const Center(child: Text('Code expired. Please try again.'));
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Your verification code',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 4),
        const Text(
          '123 456',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: 8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Expires in $_remaining seconds',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }
}

// Scenario 2 — good: OTP with warning at 10s and resend button
class _GoodOtpTimer extends StatefulWidget {
  const _GoodOtpTimer();

  @override
  State<_GoodOtpTimer> createState() => _GoodOtpTimerState();
}

class _GoodOtpTimerState extends State<_GoodOtpTimer> {
  Timer? _timer;
  int _remaining = 30;
  bool _expired = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_remaining > 0) {
          _remaining--;
        } else {
          _expired = true;
          _timer?.cancel();
        }
      });
    });
  }

  void _resend() {
    _timer?.cancel();
    setState(() {
      _remaining = 30;
      _expired = false;
    });
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_expired) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Code expired.'),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _resend,
            child: const Text('Resend code'),
          ),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Your verification code',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 4),
        const Text(
          '123 456',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: 8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Expires in $_remaining seconds',
          style: TextStyle(
            color: _remaining <= 10 ? Colors.red : Colors.grey,
            fontSize: 12,
          ),
        ),
        if (_remaining <= 10)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Code expiring soon!',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                ElevatedButton(
                  onPressed: _resend,
                  child: const Text('Resend code'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

final List<DemoScenario> timingAdjustableDemos = [
  DemoScenario(
    title: 'Auto-logout with no warning',
    badWidget: (context) => const _BadAutoLogout(),
    goodWidget: (context) => const _GoodAutoLogout(),
    badCode: '''Timer(const Duration(seconds: 30), () {
  setState(() => _timedOut = true);
});
// No warning shown before timeout''',
    goodCode: '''// Show warning at 20 seconds remaining
if (_remaining <= 20)
  Column(children: [
    Text('Your session is about to expire!'),
    ElevatedButton(
      onPressed: _extendSession,
      child: Text('Extend time'),
    ),
  ])''',
    explanation:
        'WCAG 2.2.1 requires that users are warned before a time limit '
        'expires and given an option to extend it. An auto-logout with no '
        'warning can cause users to lose in-progress work. The good widget '
        'shows a warning with an "Extend time" button that resets the '
        'countdown, giving users with disabilities time to respond.',
  ),
  DemoScenario(
    title: 'OTP code with no warning or resend',
    badWidget: (context) => const _BadOtpTimer(),
    goodWidget: (context) => const _GoodOtpTimer(),
    badCode: '''// Code just disappears after 30 seconds
if (_remaining == 0) {
  return Text('Code expired. Please try again.');
}
Text('Expires in \$_remaining seconds',
    style: TextStyle(color: Colors.grey))''',
    goodCode: '''// Warn at 10 seconds, offer resend
Text(
  'Expires in \$_remaining seconds',
  style: TextStyle(
    color: _remaining <= 10 ? Colors.red : Colors.grey,
  ),
),
if (_remaining <= 10)
  ElevatedButton(
    onPressed: _resend,
    child: Text('Resend code'),
  )''',
    explanation:
        'OTP codes are a common mobile time limit — WCAG 2.2.1 requires '
        'users be warned before expiry and given a way to extend or reset '
        'the time. Without a warning, users with cognitive disabilities, '
        'slow typing speed, or screen reader navigation may miss the window. '
        'The good widget turns the countdown red at 10 seconds and surfaces '
        'a "Resend code" button before the user is locked out.',
  ),
];
