import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> linkPurposeDemos = [
  DemoScenario(
    title: 'Vague link text',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Order #1234 — Delivered'),
        TextButton(
          onPressed: () {},
          child: const Text('Click here'),
        ),
        const SizedBox(height: 8),
        const Text('Order #5678 — Processing'),
        TextButton(
          onPressed: () {},
          child: const Text('Click here'),
        ),
      ],
    ),
    goodWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Order #1234 — Delivered'),
        TextButton(
          onPressed: () {},
          child: const Text('View order #1234 details'),
        ),
        const SizedBox(height: 8),
        const Text('Order #5678 — Processing'),
        TextButton(
          onPressed: () {},
          child: const Text('View order #5678 details'),
        ),
      ],
    ),
    badCode: '''// "Click here" gives no indication of destination
TextButton(onPressed: () {}, child: Text('Click here'))''',
    goodCode: '''// Descriptive text tells users exactly where the button leads
TextButton(onPressed: () {}, child: Text('View order #1234 details'))''',
    explanation:
        'WCAG 2.4.4 requires that the purpose of each link or button can be '
        'determined from the link text alone or from its immediate context. '
        'Ambiguous text like "Click here" gives screen reader users no '
        'information about the destination when navigating by interactive '
        'elements. When two buttons both say "Click here", a user navigating '
        'a list of links cannot distinguish between them. Descriptive labels '
        'like "View order #1234 details" are self-contained and unambiguous '
        'whether read in context or announced in isolation.',
  ),
  DemoScenario(
    title: 'Repeated identical link text in a list',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in ['Widget A', 'Widget B', 'Widget C'])
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item),
              TextButton(
                onPressed: () {},
                child: const Text('View'),
              ),
            ],
          ),
      ],
    ),
    goodWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in ['Widget A', 'Widget B', 'Widget C'])
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item),
              Semantics(
                label: 'View $item details',
                child: TextButton(
                  onPressed: () {},
                  child: const Text('View'),
                ),
              ),
            ],
          ),
      ],
    ),
    badCode: '''// Every row has an identical "View" button — indistinguishable by screen reader
Row(children: [
  Text('Widget A'),
  TextButton(onPressed: () {}, child: Text('View')),
])''',
    goodCode: '''// Semantics label provides a unique accessible name without changing visible text
Row(children: [
  Text('Widget A'),
  Semantics(
    label: 'View Widget A details',
    child: TextButton(onPressed: () {}, child: Text('View')),
  ),
])''',
    explanation:
        'When multiple interactive elements share identical visible text, a '
        'screen reader user navigating by element announcements hears the same '
        'label repeated and cannot distinguish their destinations. WCAG 2.4.4 '
        'allows satisfying the criterion through programmatic context. '
        'Semantics(label: ...) overrides the accessible name of the button '
        'without changing the visible "View" text — sighted users see a clean '
        'compact UI while screen reader users hear "View Widget A details", '
        '"View Widget B details", and so on, making each button unambiguous.',
  ),
];
