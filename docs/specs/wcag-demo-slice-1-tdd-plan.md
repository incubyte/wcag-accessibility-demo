# TDD Plan: WCAG Demo App -- Slice 1 (Theme, Data Layer, and Dashboard)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: `docs/specs/wcag-demo-phase-1.md`
- **Slice**: Slice 1 -- Theme, Data Layer, and Dashboard
- **Risk**: LOW
- **Acceptance Criteria**:
  1. App launches with Material 3 theme using ColorScheme.fromSeed
  2. Dashboard displays 4 cards: Perceivable, Operable, Understandable, Robust -- each showing principle number, name, and description
  3. Principle 1 (Perceivable) card is tappable and navigates to the Principle screen
  4. Principles 2, 3, and 4 are visually marked "Coming Soon" and are not tappable
  5. Data layer defines all 4 Principle objects with their sections (names and descriptions only)

## Codebase Analysis

### File Structure
- Implementation files (all new):
  - `lib/theme/app_theme.dart`
  - `lib/data/models.dart`
  - `lib/data/wcag_data.dart`
  - `lib/widgets/principle_card.dart`
  - `lib/screens/dashboard_screen.dart`
  - `lib/main.dart` (replace counter template)
- Test files (all new):
  - `test/data/models_test.dart`
  - `test/data/wcag_data_test.dart`
  - `test/theme/app_theme_test.dart`
  - `test/widgets/principle_card_test.dart`
  - `test/screens/dashboard_screen_test.dart`
- Delete: `test/widget_test.dart` (counter template test)

### Test Infrastructure
- Framework: flutter_test (built-in)
- Run command: `flutter test`
- Helpers: None yet -- use standard `testWidgets`, `find.*`, `expect` from flutter_test

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `theme/` -- no deps
- `data/` -- no deps
- `widgets/` -- depends on: data
- `screens/` -- depends on: data, widgets

---

## Behavior 1: Data models exist with correct structure

**Given** the Principle, Section, Rule, and DemoScenario model classes
**When** I construct instances with required fields
**Then** all fields are accessible and stored correctly

- [ ] **RED**: Write failing test
  - Location: `test/data/models_test.dart`
  - Test name: `test('Principle stores id, number, name, description, and sections')`
  - Create a `Principle` with known values and a list of `Section` objects. Assert each field matches.
  - Also test: `test('Section stores id, number, name, description, and rules')` -- same pattern
  - Also test: `test('Rule stores id, number, name, level, description, and scenarios')` -- same pattern
  - Also test: `test('DemoScenario stores title, badCode, goodCode, and explanation')` -- same pattern
  - Note: `DemoScenario.badWidget` and `goodWidget` are widget builders (`WidgetBuilder`); test that they are callable

- [ ] **RUN**: Confirm tests FAIL (classes do not exist yet)

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/data/models.dart`
  - Create simple immutable Dart classes with `final` fields and `const` constructors
  - `Principle({ required this.id, required this.number, required this.name, required this.description, this.sections = const [] })`
  - Same pattern for Section, Rule, DemoScenario

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: None needed -- these are plain data classes

- [ ] **COMMIT**: "feat: add WCAG data model classes"

---

## Behavior 2: WCAG data registry provides all 4 principles with sections

**Given** the static data registry
**When** I access the list of principles
**Then** I get exactly 4 principles (Perceivable, Operable, Understandable, Robust) each with correct sections

- [ ] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart`
  - Test name: `test('wcagPrinciples contains exactly 4 principles')`
  - Assert `wcagPrinciples.length == 4`
  - Test name: `test('Principle 1 is Perceivable with 4 sections')`
  - Assert first principle: number == 1, name == 'Perceivable', sections.length == 4
  - Assert section names: 'Text Alternatives', 'Time-based Media', 'Adaptable', 'Distinguishable'
  - Test name: `test('Principle 2 is Operable with correct sections')`
  - Assert number == 2, name == 'Operable', has sections
  - Test name: `test('Principle 3 is Understandable with correct sections')`
  - Test name: `test('Principle 4 is Robust with correct sections')`

- [ ] **RUN**: Confirm tests FAIL

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/data/wcag_data.dart`
  - Define `final List<Principle> wcagPrinciples = [...]` with all 4 principles
  - Each principle gets its real WCAG 2.2 sections (names and descriptions only)
  - Principle 1 sections: 1.1 Text Alternatives, 1.2 Time-based Media, 1.3 Adaptable, 1.4 Distinguishable
  - Principle 2 sections: 2.1 Keyboard Accessible, 2.2 Enough Time, 2.3 Seizures and Physical Reactions, 2.4 Navigable, 2.5 Input Modalities
  - Principle 3 sections: 3.1 Readable, 3.2 Predictable, 3.3 Input Assistance
  - Principle 4 sections: 4.1 Compatible

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: Ensure descriptions are accurate WCAG 2.2 text. No code duplication to clean up.

- [ ] **COMMIT**: "feat: add WCAG data registry with all 4 principles and sections"

---

## Behavior 3: App theme uses Material 3 with ColorScheme.fromSeed

**Given** the app theme configuration
**When** I access the theme data
**Then** it uses Material 3 and a seeded color scheme

- [ ] **RED**: Write failing test
  - Location: `test/theme/app_theme_test.dart`
  - Test name: `test('appTheme uses Material 3')`
  - Import `app_theme.dart`, assert `appTheme.useMaterial3 == true` (or that colorScheme is non-null and seed-based)
  - Test name: `test('appTheme has a ColorScheme derived from a seed color')`
  - Assert `appTheme.colorScheme` is not null

- [ ] **RUN**: Confirm tests FAIL

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/theme/app_theme.dart`
  - Export a `ThemeData` using `ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: ...), useMaterial3: true)`
  - Pick a seed color appropriate for an accessibility-focused app (e.g., `Colors.indigo` or `Colors.teal`)

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: add Material 3 app theme with seeded color scheme"

---

## Behavior 4: PrincipleCard displays principle number, name, and description

**Given** a Principle object
**When** PrincipleCard renders it (enabled, not "Coming Soon")
**Then** the card shows the principle number, name, and description

- [ ] **RED**: Write failing test
  - Location: `test/widgets/principle_card_test.dart`
  - Test name: `testWidgets('PrincipleCard displays principle number, name, and description')`
  - Create a test `Principle` with number: 1, name: 'Perceivable', description: 'Test description'
  - Pump `PrincipleCard(principle: principle, enabled: true, onTap: () {})`
  - Assert: `find.text('1')` or text containing '1', `find.text('Perceivable')`, `find.text('Test description')` all `findsOneWidget`
  - Wrap in `MaterialApp` for theme context

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/widgets/principle_card.dart`
  - A `StatelessWidget` that takes `Principle`, `bool enabled`, and `VoidCallback? onTap`
  - Renders a `Card` with the principle's number, name, and description as `Text` widgets

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed yet

- [ ] **COMMIT**: "feat: add PrincipleCard widget showing principle info"

---

## Behavior 5: PrincipleCard shows "Coming Soon" when disabled

**Given** a Principle object and the card is disabled
**When** PrincipleCard renders
**Then** the card shows "Coming Soon" text and is visually distinct (e.g., reduced opacity or muted)

- [ ] **RED**: Write failing test
  - Location: `test/widgets/principle_card_test.dart`
  - Test name: `testWidgets('PrincipleCard shows Coming Soon badge when disabled')`
  - Pump `PrincipleCard(principle: principle, enabled: false)`
  - Assert: `find.text('Coming Soon')` findsOneWidget

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Add conditional "Coming Soon" rendering when `enabled == false`

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: PrincipleCard shows Coming Soon when disabled"

---

## Behavior 6: Disabled PrincipleCard is not tappable

**Given** a disabled PrincipleCard
**When** the user taps it
**Then** the onTap callback is NOT invoked

- [ ] **RED**: Write failing test
  - Location: `test/widgets/principle_card_test.dart`
  - Test name: `testWidgets('disabled PrincipleCard does not respond to taps')`
  - Create a `bool tapped = false` flag and an `onTap` that sets it to true
  - Pump `PrincipleCard(principle: principle, enabled: false, onTap: () { tapped = true; })`
  - Tap the card, assert `tapped == false`

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: When `enabled == false`, do not wire up the tap gesture (e.g., do not wrap in InkWell/GestureDetector, or set onTap to null)

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: disable tap on Coming Soon principle cards"

---

## Behavior 7: Enabled PrincipleCard fires onTap when tapped

**Given** an enabled PrincipleCard
**When** the user taps it
**Then** the onTap callback IS invoked

- [ ] **RED**: Write failing test
  - Location: `test/widgets/principle_card_test.dart`
  - Test name: `testWidgets('enabled PrincipleCard calls onTap when tapped')`
  - Same pattern: flag + tap + assert `tapped == true`

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: When `enabled == true`, wire up onTap to InkWell or GestureDetector

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Review PrincipleCard -- is the enabled/disabled logic clean? Extract if needed.

- [ ] **COMMIT**: "feat: enabled PrincipleCard responds to taps"

---

## Behavior 8: Dashboard displays all 4 principle cards

**Given** the DashboardScreen
**When** it renders
**Then** all 4 principle names are visible: Perceivable, Operable, Understandable, Robust

- [ ] **RED**: Write failing test
  - Location: `test/screens/dashboard_screen_test.dart`
  - Test name: `testWidgets('DashboardScreen displays all 4 WCAG principles')`
  - Pump `MaterialApp(home: DashboardScreen())` (wrap in MaterialApp for Scaffold/theme)
  - Assert: `find.text('Perceivable')`, `find.text('Operable')`, `find.text('Understandable')`, `find.text('Robust')` all findsOneWidget

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Implement DashboardScreen
  - Location: `lib/screens/dashboard_screen.dart`
  - A `StatelessWidget` with a `Scaffold`, an `AppBar` with title, and a body that maps `wcagPrinciples` to `PrincipleCard` widgets
  - Principle 1 gets `enabled: true`, Principles 2-4 get `enabled: false`

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: add DashboardScreen displaying all 4 principle cards"

---

## Behavior 9: Only Principle 1 card is tappable on Dashboard; 2, 3, 4 show Coming Soon

**Given** the DashboardScreen
**When** it renders
**Then** Principles 2, 3, and 4 show "Coming Soon" and Principle 1 does not

- [ ] **RED**: Write failing test
  - Location: `test/screens/dashboard_screen_test.dart`
  - Test name: `testWidgets('Dashboard marks Principles 2, 3, 4 as Coming Soon')`
  - Pump `MaterialApp(home: DashboardScreen())`
  - Assert: `find.text('Coming Soon')` finds exactly 3 widgets (one for each disabled principle)

- [ ] **RUN**: Confirm test FAILS (should already pass if Behavior 8 was built correctly -- if so, this confirms the behavior and you skip GREEN)

- [ ] **GREEN**: If not already passing, adjust DashboardScreen to pass `enabled: false` for principles 2-4

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "test: verify Coming Soon on non-Perceivable principles"

---

## Behavior 10: Tapping Perceivable card navigates to Principle screen

**Given** the DashboardScreen
**When** the user taps the Perceivable card
**Then** a new screen is pushed (navigation occurs)

- [ ] **RED**: Write failing test
  - Location: `test/screens/dashboard_screen_test.dart`
  - Test name: `testWidgets('tapping Perceivable card navigates to Principle screen')`
  - Pump `MaterialApp(home: DashboardScreen())`
  - Tap `find.text('Perceivable')` (or the card containing it)
  - `await tester.pumpAndSettle()`
  - Assert: a new route was pushed. The simplest approach: after tap and pumpAndSettle, check that `find.text('Perceivable')` still exists (it will be on the new screen's AppBar) AND that the Dashboard is no longer the top route. Alternatively, assert that a Placeholder or stub PrincipleScreen widget is now visible.
  - Note: Since PrincipleScreen does not exist yet (it is Slice 2), use a minimal stub/placeholder for now. The DashboardScreen onTap should do `Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(title: Text(principle.name)))))` or push to a placeholder PrincipleScreen.

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: In DashboardScreen, wire the Perceivable card's onTap to `Navigator.push` with a placeholder screen (simple Scaffold with the principle name in the AppBar). This placeholder will be replaced in Slice 2.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: Perceivable card navigates to placeholder Principle screen"

---

## Behavior 11: App launches with correct theme and DashboardScreen as home

**Given** the app entry point (main.dart)
**When** the app launches
**Then** it uses the Material 3 theme and shows the DashboardScreen

- [ ] **RED**: Write failing test
  - Location: `test/main_test.dart` (or overwrite `test/widget_test.dart`)
  - Test name: `testWidgets('app launches with Material 3 theme and DashboardScreen')`
  - Pump the root `MyApp()` (or whatever the app widget is named)
  - Assert: `find.byType(DashboardScreen)` findsOneWidget
  - Assert: the MaterialApp uses the theme from app_theme.dart (verify `Theme.of(context).useMaterial3` is true by checking a widget rendered with the theme)

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Replace `lib/main.dart` entirely
  - Import `app_theme.dart` and `dashboard_screen.dart`
  - `MaterialApp(theme: appTheme, home: const DashboardScreen())`
  - Delete the counter template code

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Delete `test/widget_test.dart` (old counter test). Clean up any unused imports.

- [ ] **COMMIT**: "feat: wire up main.dart with theme and DashboardScreen"

---

## Edge Cases (LOW risk -- light coverage)

### Empty sections list
- [ ] **RED**: Test -- `test('Principle with empty sections list is valid')`
  - Location: `test/data/models_test.dart`
  - Create a Principle with `sections: []`, assert it constructs without error and `sections.isEmpty == true`
- [ ] **GREEN -> REFACTOR**: Should already pass if sections defaults to `const []`

### Empty rules list
- [ ] **RED**: Test -- `test('Section with empty rules list is valid')`
  - Create a Section with `rules: []`, assert it constructs and `rules.isEmpty == true`
- [ ] **GREEN -> REFACTOR**: Should already pass

### DemoScenario with null widget builders
- [ ] **RED**: Test -- `test('DemoScenario can have null badWidget and goodWidget')`
  - Location: `test/data/models_test.dart`
  - Create a DemoScenario where badWidget and goodWidget are null (since most rules will not have demo content yet)
  - Assert: constructs without error, badWidget is null
- [ ] **GREEN -> REFACTOR**: Make badWidget/goodWidget optional (nullable) in the model

- [ ] **COMMIT**: "test: edge cases for data models"

---

## Final Check

- [ ] **Run full test suite**: `flutter test` -- all tests pass
- [ ] **Review test names**: Read them top to bottom -- do they describe the feature clearly?
- [ ] **Review implementation**: Is there dead code? Unused parameters? Overly complex logic?
- [ ] **Verify module boundaries**: Confirm imports follow `.claude/BOUNDARIES.md` rules:
  - `theme/` imports nothing from the project
  - `data/` imports nothing from the project
  - `widgets/` imports only from `data/`
  - `screens/` imports only from `data/` and `widgets/`
- [ ] **Delete old template**: Ensure `test/widget_test.dart` (counter test) is removed

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| Data models | 4 | Pending |
| Data registry | 5 | Pending |
| Theme | 2 | Pending |
| PrincipleCard widget | 4 | Pending |
| DashboardScreen | 3 | Pending |
| App entry point | 1 | Pending |
| Edge cases | 3 | Pending |
| **Total** | **22** | Pending |

---

<div align="center">

[x] Reviewed

</div>
