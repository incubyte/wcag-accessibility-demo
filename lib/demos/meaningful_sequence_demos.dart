import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> meaningfulSequenceDemos = [
  DemoScenario(
    title: 'Reading order mismatch with Stack',
    badWidget: (context) => SizedBox(
      height: 80,
      width: 200,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            child: Text('Second item',
                style: TextStyle(color: Colors.grey[700])),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Text('First item',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.grey[900])),
          ),
        ],
      ),
    ),
    goodWidget: (context) => SizedBox(
      height: 80,
      width: 200,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            child: Semantics(
              sortKey: const OrdinalSortKey(1),
              child: Text('Second item',
                  style: TextStyle(color: Colors.grey[700])),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Semantics(
              sortKey: const OrdinalSortKey(0),
              child: Text('First item',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.grey[900])),
            ),
          ),
        ],
      ),
    ),
    badCode: '''Stack(
  children: [
    Positioned(
      bottom: 0,
      child: Text('Second item'),
    ),
    Positioned(
      top: 0,
      child: Text('First item'),
    ),
  ],
)''',
    goodCode: '''Stack(
  children: [
    Positioned(
      bottom: 0,
      child: Semantics(
        sortKey: OrdinalSortKey(1),
        child: Text('Second item'),
      ),
    ),
    Positioned(
      top: 0,
      child: Semantics(
        sortKey: OrdinalSortKey(0),
        child: Text('First item'),
      ),
    ),
  ],
)''',
    explanation:
        'In a Stack, screen readers traverse children in widget tree order, '
        'which may not match the visual top-to-bottom order. The bad example '
        'reads "Second item" before "First item" because of the widget tree '
        'order. Using Semantics with OrdinalSortKey forces the correct '
        'reading sequence regardless of tree position.',
  ),
  DemoScenario(
    title: 'Row with reversed semantic order',
    badWidget: (context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('\$29.99',
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.green[700])),
        const SizedBox(width: 12),
        const Text('Wireless Headphones'),
      ],
    ),
    goodWidget: (context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          sortKey: const OrdinalSortKey(1),
          child: Text('\$29.99',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.green[700])),
        ),
        const SizedBox(width: 12),
        Semantics(
          sortKey: const OrdinalSortKey(0),
          child: const Text('Wireless Headphones'),
        ),
      ],
    ),
    badCode: '''Row(
  children: [
    Text('\$29.99'),
    SizedBox(width: 12),
    Text('Wireless Headphones'),
  ],
)''',
    goodCode: '''Row(
  children: [
    Semantics(
      sortKey: OrdinalSortKey(1),
      child: Text('\$29.99'),
    ),
    SizedBox(width: 12),
    Semantics(
      sortKey: OrdinalSortKey(0),
      child: Text('Wireless Headphones'),
    ),
  ],
)''',
    explanation:
        'When the price appears before the product name visually, screen '
        'readers announce the price first, which is confusing. Users expect '
        'to hear the product name before its price. OrdinalSortKey reorders '
        'the semantic reading sequence so the name is announced first.',
  ),
];
