import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> labelInNameDemos = [
  DemoScenario(
    title: 'Semantic label does not contain visible text',
    badWidget: (context) => Semantics(
      label: 'Find items in catalog',
      child: ElevatedButton(
        onPressed: () {},
        child: const Text('Search'),
      ),
    ),
    goodWidget: (context) => Semantics(
      label: 'Search',
      child: ElevatedButton(
        onPressed: () {},
        child: const Text('Search'),
      ),
    ),
    badCode: '''// Semantic label is completely different from visible text
// Voice Control users who say "Search" will not activate this button
Semantics(
  label: 'Find items in catalog',
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Search'),
  ),
)''',
    goodCode: '''// Semantic label matches visible text — voice and screen reader users agree
Semantics(
  label: 'Search',
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Search'),
  ),
)''',
    explanation:
        'WCAG 2.5.3 requires that for user interface components with labels that '
        'include text or images of text, the accessible name contains the visible '
        'text. Voice Control users (e.g., Dragon NaturallySpeaking, iOS Voice '
        'Control) activate controls by speaking the visible label. If the '
        'accessible name (Semantics.label) differs from the visible text, the '
        'voice command "Search" will not match "Find items in catalog" and the '
        'button becomes unreachable by voice. The accessible name can be longer '
        'than the visible text (e.g., "Search for products" extends "Search") '
        'but must contain the visible text as a substring.',
  ),
  DemoScenario(
    title: 'Icon button tooltip mismatches visible intent',
    badWidget: (context) => Tooltip(
      message: 'Go',
      child: IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {},
      ),
    ),
    goodWidget: (context) => Tooltip(
      message: 'Search',
      child: IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {},
      ),
    ),
    badCode: '''// Tooltip "Go" does not reflect what the search icon visually conveys
// Voice Control users saying "Search" cannot activate this button
Tooltip(
  message: 'Go',
  child: IconButton(icon: Icon(Icons.search), onPressed: () {}),
)''',
    goodCode: '''// Tooltip matches the icon's visual meaning — voice commands work as expected
Tooltip(
  message: 'Search',
  child: IconButton(icon: Icon(Icons.search), onPressed: () {}),
)''',
    explanation:
        'For icon-only buttons, the `Tooltip` message (or `Semantics.label`) '
        'becomes the accessible name — it is what screen readers announce and '
        'what Voice Control users must say to activate the button. '
        'When the tooltip says "Go" but the icon is a magnifying glass, a '
        'sighted user who uses Voice Control will say "Search" and find no '
        'match, while a screen reader user hears "Go" with no visual context. '
        'WCAG 2.5.3 requires the accessible name to contain the visible text or, '
        'for icon-only buttons, to accurately describe the icon\'s purpose so '
        'that voice and visual cues agree.',
  ),
];
