# Spec: WCAG Demo App -- Phase 1 (Walking Skeleton)

## Overview

A Flutter app that teaches WCAG 2.2 accessibility rules through interactive demos. Phase 1 delivers the full navigation shell (Dashboard through Rule Detail) and one complete rule (1.1.1 Non-text Content) with 4 demo scenarios showing bad and good Flutter accessibility practices side by side.

## Data Model Shape

```
Principle  { id, number, name, description, sections[] }
Section    { id, number, name, description, rules[] }
Rule       { id, number, name, level (A/AA/AAA), description, scenarios[] }
DemoScenario { title, badWidget (builder), goodWidget (builder),
               badCode (string), goodCode (string), explanation }
```

All 4 principles defined structurally. Only Principle 1 > Section 1.1 > Rule 1.1.1 has demo content.

---

## Slice 1: Theme, Data Layer, and Dashboard

The foundation. User launches the app and sees the 4 WCAG principle cards.

### Acceptance Criteria

- [x] App launches with Material 3 theme using ColorScheme.fromSeed
- [x] Dashboard displays 4 cards: Perceivable, Operable, Understandable, Robust -- each showing principle number, name, and description
- [x] Principle 1 (Perceivable) card is tappable and navigates to the Principle screen
- [x] Principles 2, 3, and 4 are visually marked "Coming Soon" and are not tappable
- [x] Data layer defines all 4 Principle objects with their sections (names and descriptions only -- no demo content beyond 1.1.1)

### Module Boundaries

- `theme/` owns Material 3 theme config (no deps)
- `data/` owns model classes and content registry (no deps)
- `widgets/` owns PrincipleCard (depends on: data)
- `screens/` owns DashboardScreen (depends on: data, widgets)

---

## Slice 2: Principle and Section Screens (Navigation Drill-Down)

User can navigate from Dashboard all the way to a specific rule.

### Acceptance Criteria

- [x] Principle screen for Perceivable lists its 4 sections (1.1 Text Alternatives, 1.2 Time-based Media, 1.3 Adaptable, 1.4 Distinguishable)
- [x] Section 1.1 is tappable and navigates to the Section screen; sections 1.2-1.4 are shown as "Coming Soon" and not tappable
- [x] Section screen for Text Alternatives lists Rule 1.1.1 (Non-text Content, Level A) with its name and summary
- [x] Tapping Rule 1.1.1 navigates to the Rule Detail screen
- [x] Back navigation works at every level (Principle back to Dashboard, Section back to Principle, Rule Detail back to Section)

### Navigation

All transitions use `Navigator.push`. No routing package.

---

## Slice 3: Rule Detail Screen with Demo Scenarios

The core learning experience. User sees rule 1.1.1 explained through 4 interactive demo scenarios.

### Acceptance Criteria

- [x] Rule Detail screen shows rule number (1.1.1), name (Non-text Content), conformance level (A), and a plain-language explanation
- [x] Screen displays 4 demo scenarios in a vertical scroll: (1) Image semanticLabel, (2) Icon semantic label, (3) IconButton tooltip, (4) Decorative image exclusion
- [x] Each scenario shows a bad-practice block with red accent containing a live widget and its source code below
- [x] Each scenario shows a good-practice block with green accent containing a live widget and its source code below
- [x] Code snippets render in monospaced font inside a shaded container
- [x] Each scenario includes a brief explanation of what a screen reader user experiences (bad vs good)
- [x] Image assets used in demos are bundled locally in the assets/ folder

### Demo Scenario Content

**Scenario 1 -- Image semanticLabel:**
Bad: `Image.asset` without semanticLabel. Good: same image with descriptive semanticLabel.

**Scenario 2 -- Icon semantic label:**
Bad: `Icon` with no accessibility label. Good: Icon with `semanticLabel` or wrapped in `Semantics`.

**Scenario 3 -- IconButton tooltip:**
Bad: `IconButton` with no tooltip. Good: same IconButton with descriptive tooltip.

**Scenario 4 -- Decorative image exclusion:**
Bad: decorative image cluttering screen reader output. Good: same image with `excludeFromSemantics: true`.

### Module Boundaries

- `demos/` owns all bad/good widget builders (no deps)
- `widgets/` owns DemoScenarioBlock, CodeSnippetView, BadGoodAccentContainer (depends on: data)
- `screens/` owns RuleDetailScreen (depends on: data, widgets)

---

## Out of Scope

- Principles 2, 3, and 4 content (structure only, no demos)
- Sections beyond 1.1 content (structure only, no demos)
- Syntax highlighting for code snippets (plain monospaced text only)
- Automated accessibility auditing or testing tools
- User accounts, progress tracking, or gamification
- Backend services or network calls
- Search or filtering
- Platform-specific accessibility API documentation

## Technical Context

- **Greenfield project:** Default Flutter counter template will be replaced entirely
- **Patterns to follow:** Material 3 theme, plain Dart objects for data (no code generation), Navigator.push for routing
- **Key dependencies:** Flutter SDK only -- no third-party packages required
- **Assets:** Bundle sample images in `assets/` folder, register in pubspec.yaml
- **Module boundaries:** Enforced per `.claude/BOUNDARIES.md` -- no circular deps, modules import only declared dependencies
- **Risk level:** LOW

---

<div align="center">

[x] Reviewed

</div>
