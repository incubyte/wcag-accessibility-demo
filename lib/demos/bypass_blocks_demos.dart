import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> bypassBlocksDemos = [
  DemoScenario(
    title: 'No semantic grouping for repeated navigation',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(onPressed: () {}, child: const Text('Home')),
        TextButton(onPressed: () {}, child: const Text('Orders')),
        TextButton(onPressed: () {}, child: const Text('Profile')),
        TextButton(onPressed: () {}, child: const Text('Settings')),
      ],
    ),
    goodWidget: (context) => Semantics(
      container: true,
      label: 'Navigation',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextButton(onPressed: () {}, child: const Text('Home')),
          TextButton(onPressed: () {}, child: const Text('Orders')),
          TextButton(onPressed: () {}, child: const Text('Profile')),
          TextButton(onPressed: () {}, child: const Text('Settings')),
        ],
      ),
    ),
    badCode: '''// Plain Column — screen reader must swipe through every item
Column(
  children: [
    TextButton(onPressed: () {}, child: Text('Home')),
    TextButton(onPressed: () {}, child: Text('Orders')),
    TextButton(onPressed: () {}, child: Text('Profile')),
    TextButton(onPressed: () {}, child: Text('Settings')),
  ],
)''',
    goodCode: '''// Semantics container — screen reader can skip the whole block
Semantics(
  container: true,
  label: 'Navigation',
  child: Column(
    children: [
      TextButton(onPressed: () {}, child: Text('Home')),
      TextButton(onPressed: () {}, child: Text('Orders')),
      TextButton(onPressed: () {}, child: Text('Profile')),
      TextButton(onPressed: () {}, child: Text('Settings')),
    ],
  ),
)''',
    explanation:
        'WCAG 2.4.1 requires a mechanism to bypass repeated blocks of '
        'content. On mobile, screen reader users (TalkBack/VoiceOver) '
        'navigate by swiping through focusable elements. Without semantic '
        'grouping, a user must swipe past every navigation item to reach '
        'the main content. Wrapping the nav in '
        'Semantics(container: true, label: "Navigation") creates a named '
        'landmark container. Users can then jump directly to "Main content" '
        'or skip "Navigation" as a single unit, bypassing all items inside it.',
  ),
  DemoScenario(
    title: 'Unlabeled content regions',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.blue.shade50,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Navigation',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Home'),
              Text('Orders'),
            ],
          ),
        ),
        const Divider(),
        Container(
          padding: const EdgeInsets.all(8),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Main content',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Welcome! Here is your order summary.'),
            ],
          ),
        ),
      ],
    ),
    goodWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: 'Navigation',
          child: Container(
            padding: const EdgeInsets.all(8),
            color: Colors.blue.shade50,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Navigation',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Home'),
                Text('Orders'),
              ],
            ),
          ),
        ),
        const Divider(),
        Semantics(
          label: 'Main content',
          child: Container(
            padding: const EdgeInsets.all(8),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Main content',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Welcome! Here is your order summary.'),
              ],
            ),
          ),
        ),
      ],
    ),
    badCode: '''// Two sections with no semantic labels — no landmarks to jump to
Column(children: [
  Container(child: Column(children: [Text('Navigation'), ...])),
  Divider(),
  Container(child: Column(children: [Text('Main content'), ...])),
])''',
    goodCode: '''// Each region labeled — screen reader users can jump by landmark
Column(children: [
  Semantics(
    label: 'Navigation',
    child: Container(child: Column(children: [Text('Navigation'), ...])),
  ),
  Divider(),
  Semantics(
    label: 'Main content',
    child: Container(child: Column(children: [Text('Main content'), ...])),
  ),
])''',
    explanation:
        'Without semantic labels on content regions, screen reader users '
        'must traverse all elements linearly to understand page structure. '
        'Wrapping each section in Semantics(label: ...) creates named '
        'landmarks (similar to HTML <nav> and <main>). TalkBack and '
        'VoiceOver expose these as navigation destinations, allowing users '
        'to jump directly to "Main content" without swiping through the '
        'entire navigation region first.',
  ),
];
