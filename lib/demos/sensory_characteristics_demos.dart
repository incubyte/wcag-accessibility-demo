import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> sensoryCharacteristicsDemos = [
  DemoScenario(
    title: 'Instructions referencing shape only',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Press the round button to submit'),
        const SizedBox(height: 12),
        FloatingActionButton(
          onPressed: () {},
          mini: true,
          heroTag: 'sensory_bad_fab',
          child: const Icon(Icons.check),
        ),
      ],
    ),
    goodWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Press the "Submit Order" button to submit'),
        const SizedBox(height: 12),
        FloatingActionButton(
          onPressed: () {},
          mini: true,
          heroTag: 'sensory_good_fab',
          tooltip: 'Submit Order',
          child: const Icon(Icons.check),
        ),
      ],
    ),
    badCode: '''Column(
  children: [
    Text('Press the round button to submit'),
    FloatingActionButton(
      onPressed: () {},
      child: Icon(Icons.check),
    ),
  ],
)''',
    goodCode: '''Column(
  children: [
    Text('Press the "Submit Order" button'),
    FloatingActionButton(
      onPressed: () {},
      tooltip: 'Submit Order',
      child: Icon(Icons.check),
    ),
  ],
)''',
    explanation:
        'Referring to a control by its shape ("the round button") assumes '
        'the user can see it. Screen reader users cannot perceive shape. '
        'Reference controls by their accessible name instead, and ensure '
        'the control has a tooltip or label that matches the instruction.',
  ),
  DemoScenario(
    title: 'Instructions referencing position only',
    badWidget: (context) => const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.menu),
              Text('Menu', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Text('Use the menu on the left to navigate'),
          ),
        ),
      ],
    ),
    goodWidget: (context) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: 'Navigation menu',
          child: const SizedBox(
            width: 80,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.menu),
                Text('Menu', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Text('Use the navigation menu to browse sections'),
          ),
        ),
      ],
    ),
    badCode: '''Row(
  children: [
    Column(
      children: [
        Icon(Icons.menu),
        Text('Menu'),
      ],
    ),
    Text('Use the menu on the left'),
  ],
)''',
    goodCode: '''Row(
  children: [
    Semantics(
      label: 'Navigation menu',
      child: Column(
        children: [
          Icon(Icons.menu),
          Text('Menu'),
        ],
      ),
    ),
    Text('Use the navigation menu'),
  ],
)''',
    explanation:
        'Position-based instructions ("on the left", "at the top") break '
        'when layouts reflow on different screen sizes and are meaningless '
        'to screen reader users. Instead, reference the element by its '
        'semantic label or visible name, and ensure the element has one.',
  ),
];
