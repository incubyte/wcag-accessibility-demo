import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> pageTitledDemos = [
  DemoScenario(
    title: 'Screen with no semantic route title',
    badWidget: (context) => Scaffold(
      body: Center(child: const Text('Order History Screen')),
    ),
    goodWidget: (context) => Semantics(
      namesRoute: true,
      label: 'Order History',
      child: Scaffold(
        body: const Center(child: Text('Order History Screen')),
      ),
    ),
    badCode: '''// No AppBar, no Semantics route label — screen reader announces nothing
Scaffold(
  body: Center(child: Text('Order History Screen')),
)''',
    goodCode: '''// namesRoute: true tells TalkBack/VoiceOver this is the screen title
Semantics(
  namesRoute: true,
  label: 'Order History',
  child: Scaffold(
    body: Center(child: Text('Order History Screen')),
  ),
)''',
    explanation:
        'WCAG 2.4.2 requires that every screen or page have a descriptive '
        'title that helps users understand where they are. In Flutter, '
        'Semantics(namesRoute: true, label: "Order History") is the '
        'programmatic equivalent of a page title — TalkBack and VoiceOver '
        'announce this label when the screen appears. Without it, screen '
        'reader users hear nothing when a route opens, leaving them '
        'disoriented when navigating between screens. An AppBar title also '
        'provides a visual title but does not automatically set the route '
        'semantics label.',
  ),
  DemoScenario(
    title: 'Generic or missing AppBar title',
    badWidget: (context) => Scaffold(
      appBar: AppBar(title: const Text('Page')),
      body: const Center(child: Text('Order History Screen')),
    ),
    goodWidget: (context) => Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: const Center(child: Text('Order History Screen')),
    ),
    badCode: '''// "Page" gives no context — could be any screen in the app
Scaffold(
  appBar: AppBar(title: Text('Page')),
  body: Center(child: Text('Order History Screen')),
)''',
    goodCode: '''// Descriptive title — users immediately know where they are
Scaffold(
  appBar: AppBar(title: Text('Order History')),
  body: Center(child: Text('Order History Screen')),
)''',
    explanation:
        'A generic title like "Page" or "Screen" tells users nothing about '
        'the content they are viewing. WCAG 2.4.2 requires titles to '
        'describe the topic or purpose of the screen. Descriptive AppBar '
        'titles benefit all users — sighted users scan them to orient '
        'themselves, while screen reader users hear them announced when '
        'the route opens. Titles should be concise but specific enough '
        'to distinguish this screen from others in the app.',
  ),
];
