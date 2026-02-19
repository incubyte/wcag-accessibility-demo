# Discovery: WCAG 2.2 Accessibility Demo App

## Why

Flutter developers often struggle with WCAG 2.2 accessibility rules because the guidelines are written in abstract, platform-neutral language. There is no Flutter-specific resource that shows developers what bad accessibility looks like and how to fix it -- side by side, in real Flutter code. This app bridges that gap by teaching each WCAG rule through interactive, visual examples that developers can see, touch, and copy.

## Who

**Primary user: Flutter developers** -- ranging from beginners to intermediate developers who want to learn (or refresh) accessibility best practices. They need to see concrete Flutter code, not abstract specifications. They want to understand what a screen reader encounters when accessibility is done wrong, and what "done right" looks like in practice.

**Secondary beneficiary: Development teams and leads** -- who can use this app as a reference tool during code reviews or onboarding to establish accessibility standards.

## Success Criteria

- A developer can open the app, navigate to any WCAG rule, and immediately understand the rule through a bad example and a good example rendered as live Flutter widgets with corresponding source code.
- The app's data model and navigation cleanly support all 4 WCAG principles, even though only Principle 1 / Section 1.1 is built in this first release.
- Adding a new WCAG rule in a future build requires only adding data and demo widgets -- no structural changes to navigation, data models, or screens.
- The app itself follows accessibility best practices (it practices what it preaches).

## Problem Statement

WCAG 2.2 is the global standard for digital accessibility, but its documentation is dense and platform-agnostic. Flutter developers have no interactive, Flutter-specific learning tool that shows them exactly which widgets and properties matter for each rule. Without concrete examples, developers either skip accessibility entirely or implement it incorrectly. This app solves that by making every rule tangible -- here is the wrong way, here is the right way, here is the code.

## Hypotheses

- H1: Showing bad and good examples side by side (vertical scroll, bad first) is more effective for learning than showing them in isolation or behind tabs.
- H2: Rendering live widgets alongside code snippets gives developers both the "what it looks like" and the "how to build it" in a single glance, which is more useful than either alone.
- H3: Four demo scenarios for rule 1.1.1 (Image, Icon, IconButton, decorative exclusion) provide enough coverage to demonstrate the breadth of "non-text content" in Flutter without overwhelming the user.
- H4: A hierarchical data model (Principle > Section > Rule > Examples) will scale cleanly to all 4 WCAG principles without requiring structural rework.

## Out of Scope

- Principles 2 (Operable), 3 (Understandable), and 4 (Robust) -- these will be added in future builds.
- Sections beyond 1.1 within Principle 1 -- only Section 1.1 (Text Alternatives) is included.
- Automated accessibility auditing or testing tools within the app.
- User accounts, progress tracking, or gamification.
- Backend services or network-dependent features -- all content is bundled locally.
- Platform-specific accessibility APIs (the app teaches Flutter-level accessibility, not native Android/iOS APIs).

---

## App Structure

The app follows a 4-screen drill-down hierarchy that mirrors the WCAG specification structure.

### Screen 1: Dashboard

The home screen. Displays all 4 WCAG principles as cards in a grid or list:

1. Perceivable
2. Operable
3. Understandable
4. Robust

Each card shows the principle number, name, and a brief description. In this first build, only Principle 1 (Perceivable) is tappable. The other three are visible but grayed out or marked "Coming Soon" to communicate the app's future direction.

### Screen 2: Principle Screen

Shows the sections within a selected principle. For Principle 1 (Perceivable), the sections are:

- 1.1 Text Alternatives
- 1.2 Time-based Media
- 1.3 Adaptable
- 1.4 Distinguishable

In this first build, only Section 1.1 is tappable. The rest appear as placeholders.

### Screen 3: Section Screen

Shows the individual rules within a section. For Section 1.1 (Text Alternatives), there is one rule:

- 1.1.1 Non-text Content (Level A)

Each rule card shows the rule number, name, conformance level (A, AA, or AAA), and a one-line summary.

### Screen 4: Rule Detail Screen

The main learning screen. This is where the teaching happens.

**Layout (vertical scroll, single page):**

1. **Rule header** -- Rule number, name, conformance level, and a plain-language explanation of what the rule requires.

2. **Demo scenarios** -- Each scenario is a self-contained example block. For rule 1.1.1, there are 4 scenarios (described below). Each scenario contains:

   **Bad Practice block (red accent):**
   - A label or heading indicating this is the wrong approach.
   - The live rendered Flutter widget (the actual bad example the user can see and interact with).
   - The Dart source code for that widget, displayed with syntax highlighting below the live widget.

   **Good Practice block (green accent):**
   - A label or heading indicating this is the correct approach.
   - The live rendered Flutter widget (the fixed, accessible version).
   - The Dart source code for that widget, displayed with syntax highlighting below the live widget.

3. **Why it matters** -- A brief note explaining what a screen reader user experiences with the bad version vs the good version.

---

## Rule 1.1.1 Demo Scenarios

### Scenario 1: Image without/with semanticLabel

**Bad:** An `Image.asset` (or `Image.network`) displayed without a `semanticLabel`. A screen reader user encounters this image and gets no information about what it shows.

**Good:** The same image with a descriptive `semanticLabel` property. The screen reader announces the description.

### Scenario 2: Icon without/with semantic label

**Bad:** An `Icon` widget rendered without any accessibility label. Screen readers either skip it or announce something unhelpful like "image."

**Good:** The same icon wrapped in a `Semantics` widget with a `label` property, or using the `semanticLabel` parameter. The screen reader announces the icon's purpose.

### Scenario 3: IconButton without/with tooltip

**Bad:** An `IconButton` with no `tooltip` property. The button is tappable but a screen reader user has no idea what it does.

**Good:** The same `IconButton` with a `tooltip` property set to a descriptive string. The screen reader announces the button's action.

### Scenario 4: Decorative image exclusion

**Bad:** A purely decorative image (a background pattern, a visual divider) that has a meaningless `semanticLabel` or no exclusion, cluttering the screen reader's output with noise.

**Good:** The same decorative image with `excludeFromSemantics: true`, so screen readers skip it entirely. The user hears only meaningful content.

---

## Data Model Approach

The content is structured as a hierarchy of plain Dart objects, defined in code (no database, no JSON files). This keeps the first build simple and avoids premature abstraction.

- **Principle** -- has an id, number (1-4), name, description, and a list of Sections.
- **Section** -- has an id, number (e.g., "1.1"), name, description, and a list of Rules.
- **Rule** -- has an id, number (e.g., "1.1.1"), name, conformance level (A/AA/AAA), description, and a list of DemoScenarios.
- **DemoScenario** -- has a title, a bad-practice widget builder, a good-practice widget builder, bad-practice source code (as a string), good-practice source code (as a string), and an explanation of why it matters.

All 4 principles and their sections are defined in the data layer from the start (with names and descriptions), even though only Principle 1 / Section 1.1 / Rule 1.1.1 has demo content. This means the Dashboard and Principle screens look complete, and adding content later is a matter of filling in demo scenarios -- not changing the data model.

---

## Visual Style

- Clean Material 3 using Flutter's `ThemeData` with `colorScheme: ColorScheme.fromSeed(...)`.
- Bad practice examples use a red-tinted container or border accent.
- Good practice examples use a green-tinted container or border accent.
- Code snippets are displayed in a monospaced font inside a lightly shaded container. Syntax highlighting is a nice-to-have but not required for the first build.
- Cards on the Dashboard, Principle, and Section screens follow standard Material 3 card patterns.

---

## Scalability Considerations

- The data model supports all 4 principles from day one. Adding Principle 2 means adding Section and Rule objects with their demo scenarios -- no navigation or screen changes needed.
- Each DemoScenario references widget builders, so new rules can introduce any Flutter widget as a demo without modifying the rule detail screen.
- The navigation pattern (Dashboard > Principle > Section > Rule) is fixed and does not change as content grows.
- If the number of demo scenarios per rule grows large, the vertical scroll layout handles it naturally.

---

## Milestone Map

### Phase 1: Walking Skeleton -- One Rule, End to End

The first working version. A user can launch the app, navigate from the dashboard to a single rule, and learn from real examples.

- Dashboard screen showing all 4 WCAG principles (only Principle 1 is active, others shown as "Coming Soon")
- Principle screen for Perceivable showing its 4 sections (only Section 1.1 is active)
- Section screen for Text Alternatives showing Rule 1.1.1
- Rule detail screen for 1.1.1 with all 4 demo scenarios (Image, Icon, IconButton, Decorative exclusion), each showing bad and good live widgets with code snippets below
- Material 3 theming applied throughout
- Red/green accent visual distinction for bad/good examples
- Data model supporting all 4 principles (structure only, content for 1.1.1 only)

### Phase 2: Complete Principle 1 (Perceivable)

Fill in the remaining sections and rules under Principle 1.

- Section 1.2 (Time-based Media) rules with demo scenarios
- Section 1.3 (Adaptable) rules with demo scenarios
- Section 1.4 (Distinguishable) rules with demo scenarios
- Syntax highlighting for code snippets (if not done in Phase 1)

### Phase 3: Principles 2, 3, and 4

Expand to cover the full WCAG 2.2 specification.

- Principle 2 (Operable) -- all sections and rules
- Principle 3 (Understandable) -- all sections and rules
- Principle 4 (Robust) -- all sections and rules
- Potential additions: search, bookmarking, or progress tracking based on user feedback from Phase 1 and 2

---

## Module Structure

- `data/` -- owns: Principle, Section, Rule, and DemoScenario model classes; the static content registry that defines all WCAG data. Depends on: (none)
- `screens/` -- owns: DashboardScreen, PrincipleScreen, SectionScreen, RuleDetailScreen. Depends on: data, widgets
- `widgets/` -- owns: reusable UI components (PrincipleCard, RuleCard, DemoScenarioBlock, CodeSnippetView, BadGoodAccentContainer). Depends on: data
- `demos/` -- owns: the actual bad-practice and good-practice widget builders for each rule's scenarios. Depends on: (none)
- `theme/` -- owns: Material 3 theme configuration, color constants for bad/good accents. Depends on: (none)

---

## Resolved Decisions

- **Code snippet display:** Monospaced text in a shaded container for Phase 1. No syntax highlighting dependency. Can upgrade later.
- **Screen reader testing:** Rely on users testing with their device's actual screen reader (TalkBack / VoiceOver). No simulation built into the app.
- **Navigation:** Simple `Navigator.push` for the 4-screen hierarchy. No extra dependency. Can migrate to go_router later if needed.
- **Image assets:** Bundle small sample images in the `assets/` folder. Works offline, no network dependency.

---

## Revised Assessment

Size: **FEATURE** -- This is a single principle with one rule containing 4 demo scenarios, plus a navigation shell. The data model and screens are straightforward. One phase delivers the complete walking skeleton.

Greenfield: **yes** -- Fresh Flutter project with only the default counter template. No existing patterns to follow or preserve.

---

<div align="center">

[x] Reviewed

</div>
