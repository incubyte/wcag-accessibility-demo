import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

final List<DemoScenario> languageOfPageDemos = [
  DemoScenario(
    title: 'No locale set on MaterialApp',
    badWidget: (context) => SizedBox(
      height: 120,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(title: const Text('My App')),
          body: const Center(child: Text('Welcome')),
        ),
      ),
    ),
    goodWidget: (context) => SizedBox(
      height: 120,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('en'),
        home: Scaffold(
          appBar: AppBar(title: const Text('My App')),
          body: const Center(child: Text('Welcome')),
        ),
      ),
    ),
    badCode: '''MaterialApp(
  home: MyHomePage(), // no locale declared
)''',
    goodCode: '''MaterialApp(
  locale: const Locale('en'), // declares primary language
  home: MyHomePage(),
)''',
    explanation:
        'WCAG 3.1.1 requires the primary language of the content to be '
        'programmatically determinable. In Flutter, setting locale on MaterialApp '
        'declares the primary language to assistive technologies. Screen readers use '
        'the app locale to select the correct pronunciation engine — without it, a '
        'screen reader may mispronounce content or switch to an incorrect language '
        'voice. Always set locale: const Locale(\'en\') (or the appropriate BCP-47 '
        'language tag) so screen readers can serve users the best voice for your '
        'content.',
  ),
];
