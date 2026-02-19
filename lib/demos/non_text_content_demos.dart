import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> nonTextContentDemos = [
  DemoScenario(
    title: 'Image without/with semanticLabel',
    badWidget: (context) => Image.asset(
      'assets/sample_image.png',
      width: 120,
      height: 120,
      fit: BoxFit.cover,
    ),
    goodWidget: (context) => Image.asset(
      'assets/sample_image.png',
      width: 120,
      height: 120,
      fit: BoxFit.cover,
      semanticLabel: 'A colorful gradient sample image',
    ),
    badCode: '''Image.asset(
  'assets/sample_image.png',
  width: 120,
  height: 120,
)''',
    goodCode: '''Image.asset(
  'assets/sample_image.png',
  width: 120,
  height: 120,
  semanticLabel: 'A colorful gradient sample image',
)''',
    explanation:
        'Without semanticLabel, screen readers cannot describe the image. '
        'Users who rely on assistive technology will hear nothing or just "image". '
        'Adding semanticLabel provides a text alternative that screen readers announce.',
  ),
  DemoScenario(
    title: 'Icon without/with semantic label',
    badWidget: (context) => const Icon(
      Icons.favorite,
      size: 48,
      color: Colors.red,
    ),
    goodWidget: (context) => const Icon(
      Icons.favorite,
      size: 48,
      color: Colors.red,
      semanticLabel: 'Favorite',
    ),
    badCode: '''Icon(
  Icons.favorite,
  size: 48,
  color: Colors.red,
)''',
    goodCode: '''Icon(
  Icons.favorite,
  size: 48,
  color: Colors.red,
  semanticLabel: 'Favorite',
)''',
    explanation:
        'Without a semantic label, screen readers may skip the icon entirely '
        'or announce it as a generic "image". Adding semanticLabel tells '
        'assistive technology the icon\'s purpose.',
  ),
  DemoScenario(
    title: 'IconButton without/with tooltip',
    badWidget: (context) => IconButton(
      icon: const Icon(Icons.delete),
      onPressed: () {},
    ),
    goodWidget: (context) => IconButton(
      icon: const Icon(Icons.delete),
      tooltip: 'Delete item',
      onPressed: () {},
    ),
    badCode: '''IconButton(
  icon: Icon(Icons.delete),
  onPressed: () {},
)''',
    goodCode: '''IconButton(
  icon: Icon(Icons.delete),
  tooltip: 'Delete item',
  onPressed: () {},
)''',
    explanation:
        'Without a tooltip, screen reader users cannot determine what the button does. '
        'The tooltip property in Flutter serves as the accessible label for IconButton. '
        'Screen readers will announce "Delete item, button" instead of just "button".',
  ),
  DemoScenario(
    title: 'Decorative image exclusion',
    badWidget: (context) => Image.asset(
      'assets/sample_image.png',
      width: 120,
      height: 40,
      fit: BoxFit.cover,
      semanticLabel: 'decorative divider',
    ),
    goodWidget: (context) => Image.asset(
      'assets/sample_image.png',
      width: 120,
      height: 40,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
    ),
    badCode: '''Image.asset(
  'assets/sample_image.png',
  width: 120,
  height: 40,
  semanticLabel: 'decorative divider',
)''',
    goodCode: '''Image.asset(
  'assets/sample_image.png',
  width: 120,
  height: 40,
  excludeFromSemantics: true,
)''',
    explanation:
        'Purely decorative images (dividers, background patterns) should be excluded '
        'from the semantic tree using excludeFromSemantics: true. This prevents screen '
        'readers from announcing meaningless content and cluttering the user experience.',
  ),
];
