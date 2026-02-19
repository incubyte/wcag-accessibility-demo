import 'package:flutter/widgets.dart';

class Principle {
  final String id;
  final int number;
  final String name;
  final String description;
  final List<Section> sections;

  const Principle({
    required this.id,
    required this.number,
    required this.name,
    required this.description,
    this.sections = const [],
  });
}

class Section {
  final String id;
  final String number;
  final String name;
  final String description;
  final List<Rule> rules;

  const Section({
    required this.id,
    required this.number,
    required this.name,
    required this.description,
    this.rules = const [],
  });
}

class Rule {
  final String id;
  final String number;
  final String name;
  final String level;
  final String description;
  final List<DemoScenario> scenarios;

  const Rule({
    required this.id,
    required this.number,
    required this.name,
    required this.level,
    required this.description,
    this.scenarios = const [],
  });
}

class DemoScenario {
  final String title;
  final WidgetBuilder? badWidget;
  final WidgetBuilder? goodWidget;
  final String badCode;
  final String goodCode;
  final String explanation;

  const DemoScenario({
    required this.title,
    this.badWidget,
    this.goodWidget,
    required this.badCode,
    required this.goodCode,
    required this.explanation,
  });
}
