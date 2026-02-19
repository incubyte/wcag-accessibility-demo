import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> infoAndRelationshipsDemos = [
  DemoScenario(
    title: 'Heading hierarchy with Semantics',
    badWidget: (context) => const Text(
      'Section Title',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    ),
    goodWidget: (context) => Semantics(
      header: true,
      child: const Text(
        'Section Title',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    badCode: '''Text(
  'Section Title',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
)''',
    goodCode: '''Semantics(
  header: true,
  child: Text(
    'Section Title',
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),
)''',
    explanation:
        'Styling text to look like a heading does not make it a heading in the '
        'semantics tree. Screen readers rely on the header property to announce '
        'headings and allow users to navigate by heading. Wrap heading text in '
        'Semantics(header: true) to communicate structure to assistive technology.',
  ),
  DemoScenario(
    title: 'Form field grouping',
    badWidget: (context) => const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Full Name'),
        SizedBox(height: 4),
        SizedBox(width: 200, child: TextField()),
      ],
    ),
    goodWidget: (context) => const SizedBox(
      width: 200,
      child: TextField(
        decoration: InputDecoration(labelText: 'Full Name'),
      ),
    ),
    badCode: '''Column(
  children: [
    Text('Full Name'),
    SizedBox(height: 4),
    TextField(),
  ],
)''',
    goodCode: '''TextField(
  decoration: InputDecoration(
    labelText: 'Full Name',
  ),
)''',
    explanation:
        'Placing a Text label next to a TextField does not programmatically '
        'associate them. Screen readers see two separate, unrelated elements. '
        'Using InputDecoration with labelText creates a proper association so '
        'assistive technology announces the label when the field is focused.',
  ),
  DemoScenario(
    title: 'List structure with Semantics',
    badWidget: (context) => const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('• Apples'),
        Text('• Bananas'),
        Text('• Cherries'),
      ],
    ),
    goodWidget: (context) => SizedBox(
      height: 120,
      width: 200,
      child: ListView(
        shrinkWrap: true,
        children: const [
          ListTile(title: Text('Apples')),
          ListTile(title: Text('Bananas')),
          ListTile(title: Text('Cherries')),
        ],
      ),
    ),
    badCode: '''Column(
  children: [
    Text('• Apples'),
    Text('• Bananas'),
    Text('• Cherries'),
  ],
)''',
    goodCode: '''ListView(
  children: [
    ListTile(title: Text('Apples')),
    ListTile(title: Text('Bananas')),
    ListTile(title: Text('Cherries')),
  ],
)''',
    explanation:
        'A Column of Text widgets looks like a list visually but has no list '
        'semantics. Screen readers cannot announce "list, 3 items" because '
        'the structure is not communicated. Using ListView provides proper '
        'list semantics that assistive technology can interpret.',
  ),
];
