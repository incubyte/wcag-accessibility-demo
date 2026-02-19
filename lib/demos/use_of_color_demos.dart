import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> useOfColorDemos = [
  DemoScenario(
    title: 'Error state indicated by color only',
    badWidget: (context) => const TextField(
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        hintText: 'Required field',
      ),
    ),
    goodWidget: (context) => const TextField(
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        errorText: 'Required field',
      ),
    ),
    badCode: '''TextField(
  decoration: InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red),
    ),
    hintText: 'Required field',
  ),
)''',
    goodCode: '''TextField(
  decoration: InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red),
    ),
    errorText: 'Required field',
  ),
)''',
    explanation:
        'Color-only error indicators are invisible to users who are colorblind. '
        'Adding errorText (or an icon) ensures all users can understand the '
        'field is in an error state, regardless of color perception.',
  ),
  DemoScenario(
    title: 'Link distinguished by color only',
    badWidget: (context) => const Text(
      'Click here',
      style: TextStyle(color: Colors.blue),
    ),
    goodWidget: (context) => const Text(
      'Click here',
      style: TextStyle(
        color: Colors.blue,
        decoration: TextDecoration.underline,
      ),
    ),
    badCode: '''Text(
  'Click here',
  style: TextStyle(color: Colors.blue),
)''',
    goodCode: '''Text(
  'Click here',
  style: TextStyle(
    color: Colors.blue,
    decoration: TextDecoration.underline,
  ),
)''',
    explanation:
        'Users who cannot distinguish colors may not recognise that text is a '
        'link when color is the only visual cue. Adding an underline provides '
        'a non-color indicator that the text is interactive.',
  ),
  DemoScenario(
    title: 'Status indicator using color only',
    badWidget: (context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: Colors.green,
            shape: BoxShape.circle,
          ),
        ),
      ],
    ),
    goodWidget: (context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: Colors.green,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        const Text('Online'),
      ],
    ),
    badCode: '''Row(
  children: [
    Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: Colors.green,
        shape: BoxShape.circle,
      ),
    ),
  ],
)''',
    goodCode: '''Row(
  children: [
    Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: Colors.green,
        shape: BoxShape.circle,
      ),
    ),
    SizedBox(width: 6),
    Text('Online'),
  ],
)''',
    explanation:
        'Status conveyed only by color is inaccessible to users with color '
        'vision deficiency. Pairing the color indicator with a text label '
        'ensures the status is perceivable without relying on color alone.',
  ),
];
