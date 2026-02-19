import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — Help icon missing from one screen
class _BadHelpMissing extends StatefulWidget {
  const _BadHelpMissing();
  @override
  State<_BadHelpMissing> createState() => _BadHelpMissingState();
}

class _BadHelpMissingState extends State<_BadHelpMissing> {
  String _screen = 'A';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(() => _screen = 'A'),
              child: Text(
                'Screen A',
                style: TextStyle(
                  fontWeight:
                      _screen == 'A' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _screen = 'B'),
              child: Text(
                'Screen B',
                style: TextStyle(
                  fontWeight:
                      _screen == 'B' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
        if (_screen == 'A')
          AppBar(
            title: const Text('Home'),
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.help_outline),
                onPressed: () {},
                tooltip: 'Help',
              ),
            ],
          )
        else
          AppBar(
            title: const Text('Settings'), // no help icon
            automaticallyImplyLeading: false,
          ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Screen content here.'),
        ),
      ],
    );
  }
}

class _GoodHelpConsistent extends StatefulWidget {
  const _GoodHelpConsistent();
  @override
  State<_GoodHelpConsistent> createState() => _GoodHelpConsistentState();
}

class _GoodHelpConsistentState extends State<_GoodHelpConsistent> {
  String _screen = 'A';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(() => _screen = 'A'),
              child: Text(
                'Screen A',
                style: TextStyle(
                  fontWeight:
                      _screen == 'A' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _screen = 'B'),
              child: Text(
                'Screen B',
                style: TextStyle(
                  fontWeight:
                      _screen == 'B' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
        AppBar(
          title: Text(_screen == 'A' ? 'Home' : 'Settings'),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline),
              onPressed: () {},
              tooltip: 'Help',
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Screen content here.'),
        ),
      ],
    );
  }
}

// Scenario 2 — Help appears in different locations
class _BadHelpDifferentLocation extends StatefulWidget {
  const _BadHelpDifferentLocation();
  @override
  State<_BadHelpDifferentLocation> createState() =>
      _BadHelpDifferentLocationState();
}

class _BadHelpDifferentLocationState
    extends State<_BadHelpDifferentLocation> {
  String _screen = 'A';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(() => _screen = 'A'),
              child: Text(
                'Screen A',
                style: TextStyle(
                  fontWeight:
                      _screen == 'A' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _screen = 'B'),
              child: Text(
                'Screen B',
                style: TextStyle(
                  fontWeight:
                      _screen == 'B' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
        if (_screen == 'A')
          AppBar(
            title: const Text('Home'),
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.help_outline),
                onPressed: () {},
                tooltip: 'Help',
              ),
            ],
          )
        else
          AppBar(
            title: const Text('Profile'),
            automaticallyImplyLeading: false,
          ),
        if (_screen == 'B')
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.help_outline),
            label: const Text('Need help?'),
          ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Screen content here.'),
        ),
      ],
    );
  }
}

class _GoodHelpSameLocation extends StatefulWidget {
  const _GoodHelpSameLocation();
  @override
  State<_GoodHelpSameLocation> createState() => _GoodHelpSameLocationState();
}

class _GoodHelpSameLocationState extends State<_GoodHelpSameLocation> {
  String _screen = 'A';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(() => _screen = 'A'),
              child: Text(
                'Screen A',
                style: TextStyle(
                  fontWeight:
                      _screen == 'A' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _screen = 'B'),
              child: Text(
                'Screen B',
                style: TextStyle(
                  fontWeight:
                      _screen == 'B' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
        AppBar(
          title: Text(_screen == 'A' ? 'Home' : 'Profile'),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline),
              onPressed: () {},
              tooltip: 'Help',
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Screen content here.'),
        ),
      ],
    );
  }
}

final List<DemoScenario> consistentHelpDemos = [
  DemoScenario(
    title: 'Help icon missing from one screen',
    badWidget: (context) => const _BadHelpMissing(),
    goodWidget: (context) => const _GoodHelpConsistent(),
    badCode: '''// Screen A — has help icon
AppBar(
  title: Text('Home'),
  actions: [
    IconButton(icon: Icon(Icons.help_outline), onPressed: () {}),
  ],
)
// Screen B — help icon missing!
AppBar(title: Text('Settings'))''',
    goodCode: '''// Both screens have help icon in the same AppBar position
AppBar(
  title: Text(screenTitle),
  actions: [
    IconButton(icon: Icon(Icons.help_outline), onPressed: () {}),
  ],
)''',
    explanation:
        'WCAG 3.2.6 (added in WCAG 2.2) requires that help mechanisms '
        'appearing across multiple screens appear in the same relative location on '
        'every screen. When a help icon is present on some screens but missing on '
        'others, users with cognitive disabilities cannot reliably find assistance. '
        'They may not understand why help is unavailable on certain screens, or '
        'assume the app has no help at all. The fix is to place the help icon '
        'consistently in the AppBar actions on every screen that includes it, '
        'ensuring users always know where to look.',
  ),
  DemoScenario(
    title: 'Help appears in different locations across screens',
    badWidget: (context) => const _BadHelpDifferentLocation(),
    goodWidget: (context) => const _GoodHelpSameLocation(),
    badCode: '''// Screen A — help in AppBar actions
AppBar(
  actions: [
    IconButton(icon: Icon(Icons.help_outline), onPressed: () {}),
  ],
)
// Screen B — help as body TextButton (different location!)
TextButton.icon(
  onPressed: () {},
  icon: Icon(Icons.help_outline),
  label: Text('Need help?'),
)''',
    goodCode: '''// Both screens — help always in AppBar actions
AppBar(
  title: Text(screenTitle),
  actions: [
    IconButton(icon: Icon(Icons.help_outline), onPressed: () {}),
  ],
)''',
    explanation:
        'WCAG 3.2.6 (added in WCAG 2.2) is violated when the same help '
        'mechanism appears in different positions on different screens — for example, '
        'as an AppBar icon on one screen and as a body TextButton on another. This '
        'inconsistency increases cognitive load for users with memory or attention '
        'difficulties who must re-learn where to find help on each screen. In Flutter, '
        'the recommended pattern is to place help consistently as an IconButton in '
        'AppBar actions, using the same icon and tooltip across all screens that '
        'include a help mechanism.',
  ),
];
