# TDD Plan: WCAG Demo App — Slice 2 (Principle and Section Screens)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: Slice 2 spec (Principle and Section Screens — Navigation Drill-Down)
- **Risk**: LOW — happy path + 1-2 edge cases
- **Acceptance Criteria**:
  1. Principle screen for Perceivable lists its 4 sections (1.1 Text Alternatives, 1.2 Time-based Media, 1.3 Adaptable, 1.4 Distinguishable)
  2. Section 1.1 is tappable and navigates to the Section screen; sections 1.2-1.4 shown as "Coming Soon" and not tappable
  3. Section screen for Text Alternatives lists Rule 1.1.1 (Non-text Content, Level A) with its name and summary
  4. Tapping Rule 1.1.1 navigates to the Rule Detail screen (placeholder)
  5. Back navigation works at every level

## Codebase Analysis

### File Structure
- New widgets: `lib/widgets/section_card.dart`, `lib/widgets/rule_card.dart`
- New screens: `lib/screens/principle_screen.dart`, `lib/screens/section_screen.dart`
- New tests: `test/widgets/section_card_test.dart`, `test/widgets/rule_card_test.dart`, `test/screens/principle_screen_test.dart`, `test/screens/section_screen_test.dart`
- Modify: `lib/screens/dashboard_screen.dart` (replace placeholder navigation with real PrincipleScreen)

### Test Infrastructure
- Framework: `flutter_test` (widget tests via `testWidgets`)
- Run command: `flutter test`
- Convention: `group('WidgetName', () { testWidgets('behavior description', ...) })`
- Pattern: Wrap widget under test in `MaterialApp(home: Scaffold(body: ...))` for isolated tests; use `MaterialApp(home: ...)` for screen-level tests
- Navigation testing: `tester.tap()` then `tester.pumpAndSettle()`, assert new screen content is visible

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `widgets/` depends on: `data/`
- `screens/` depends on: `data/`, `widgets/`
- No other cross-module imports allowed

---

## Behavior 1: SectionCard displays section number, name, and description

This is the reusable card widget for listing sections. Build the widget first because PrincipleScreen will use it.

**Given** a Section model with number "1.1", name "Text Alternatives", description "Provide text alternatives..."
**When** SectionCard is rendered with `enabled: true`
**Then** the section number, name, and description are all visible

- [ ] **RED**: Write failing test
  - Location: `test/widgets/section_card_test.dart`
  - Test name: `testWidgets('displays section number, name, and description')`
  - Create a test `Section` fixture (no need for real data). Render `SectionCard(section: ..., enabled: true, onTap: () {})` inside `MaterialApp > Scaffold > body`.
  - Assert: `find.text('1.1')`, `find.text('Text Alternatives')`, `find.text('Provide text alternatives...')` all `findsOneWidget`.

- [ ] **RUN**: Confirm test FAILS (SectionCard does not exist yet)

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/widgets/section_card.dart`
  - Create `SectionCard` StatelessWidget accepting `Section section`, `bool enabled`, `VoidCallback? onTap`.
  - Build a Card with the section number, name, and description displayed. Follow the same structural pattern as `PrincipleCard` (Card > InkWell > Padding > Column with Row header).

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed yet

- [ ] **COMMIT**: "feat: SectionCard displays section info"

---

## Behavior 2: SectionCard shows "Coming Soon" badge when disabled and ignores taps

**Given** a SectionCard rendered with `enabled: false`
**When** the card is displayed / tapped
**Then** a "Coming Soon" badge is visible AND the onTap callback is NOT called

- [ ] **RED**: Write two failing tests in the same group
  - Location: `test/widgets/section_card_test.dart`
  - Test 1: `testWidgets('shows Coming Soon badge when disabled')` -- assert `find.text('Coming Soon')` findsOneWidget
  - Test 2: `testWidgets('disabled SectionCard does not respond to taps')` -- set a `tapped` bool, tap the card, assert `tapped` is false

- [ ] **RUN**: Confirm tests FAIL

- [ ] **GREEN**: Add the enabled/disabled logic to SectionCard
  - When `enabled: false`: set `InkWell.onTap` to null, show "Coming Soon" chip (same pattern as PrincipleCard).

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: SectionCard disabled state with Coming Soon badge"

---

## Behavior 3: SectionCard calls onTap when enabled and tapped

**Given** a SectionCard rendered with `enabled: true` and an onTap callback
**When** the user taps the card
**Then** the onTap callback fires

- [ ] **RED**: Write failing test
  - Location: `test/widgets/section_card_test.dart`
  - Test name: `testWidgets('enabled SectionCard calls onTap when tapped')`
  - Track tap via a boolean flag, tap the widget, assert flag is true.

- [ ] **RUN**: Confirm test FAILS (or may already pass if InkWell wiring is correct from Behavior 1 -- if it passes, skip GREEN)

- [ ] **GREEN**: Ensure InkWell.onTap is wired to the callback when enabled. Likely already done.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: SectionCard tap handling"

---

## Behavior 4: PrincipleScreen lists all 4 sections for Perceivable

**Given** the Perceivable principle (from `wcagPrinciples[0]`) which has 4 sections
**When** PrincipleScreen is rendered with that principle
**Then** all 4 section names are visible: "Text Alternatives", "Time-based Media", "Adaptable", "Distinguishable"

- [ ] **RED**: Write failing test
  - Location: `test/screens/principle_screen_test.dart`
  - Test name: `testWidgets('displays all 4 sections for Perceivable')`
  - Render `MaterialApp(home: PrincipleScreen(principle: wcagPrinciples[0]))`.
  - Assert all 4 section names found. Also assert the AppBar title shows "Perceivable".

- [ ] **RUN**: Confirm test FAILS (PrincipleScreen does not exist)

- [ ] **GREEN**: Implement PrincipleScreen
  - Location: `lib/screens/principle_screen.dart`
  - StatelessWidget taking a `Principle` parameter.
  - Scaffold with AppBar showing `principle.name`.
  - Body: ListView of SectionCard widgets for each section in `principle.sections`.
  - Section 1.1 (has rules) gets `enabled: true`; sections with no rules get `enabled: false`.
  - The enabled check: `section.rules.isNotEmpty`.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: PrincipleScreen lists sections"

---

## Behavior 5: Only Section 1.1 is tappable; 1.2-1.4 show "Coming Soon"

**Given** PrincipleScreen rendered for Perceivable
**When** the user sees the section list
**Then** sections 1.2, 1.3, 1.4 show "Coming Soon" (3 badges) and section 1.1 does NOT show "Coming Soon"

- [ ] **RED**: Write failing test
  - Location: `test/screens/principle_screen_test.dart`
  - Test name: `testWidgets('sections 1.2-1.4 show Coming Soon, section 1.1 does not')`
  - Assert `find.text('Coming Soon')` findsNWidgets(3).

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: This should already work from Behavior 4's implementation (enabled based on `rules.isNotEmpty`). If not, wire the enabled flag correctly.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "test: verify Coming Soon badges on principle screen"

---

## Behavior 6: Tapping Section 1.1 navigates to SectionScreen

**Given** PrincipleScreen is displayed for Perceivable
**When** the user taps "Text Alternatives"
**Then** the app navigates to SectionScreen which shows the section name in the AppBar

- [ ] **RED**: Write failing test
  - Location: `test/screens/principle_screen_test.dart`
  - Test name: `testWidgets('tapping Text Alternatives navigates to SectionScreen')`
  - Tap the "Text Alternatives" text, `pumpAndSettle()`.
  - Assert: the PrincipleScreen is gone (or SectionScreen content is visible). Look for section-specific content like the rule "Non-text Content" or an AppBar with "Text Alternatives".

- [ ] **RUN**: Confirm test FAILS (SectionScreen does not exist yet -- will create a minimal one)

- [ ] **GREEN**:
  - Create `lib/screens/section_screen.dart` with a minimal SectionScreen that takes a `Section` and shows its name in the AppBar.
  - Wire PrincipleScreen's SectionCard onTap to `Navigator.push` to `SectionScreen(section: section)`.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: navigate from PrincipleScreen to SectionScreen"

---

## Behavior 7: RuleCard displays rule number, name, level, and description

Build the RuleCard widget before completing SectionScreen.

**Given** a Rule with number "1.1.1", name "Non-text Content", level "A", description "All images..."
**When** RuleCard is rendered
**Then** the rule number, name, level badge, and description are visible

- [ ] **RED**: Write failing test
  - Location: `test/widgets/rule_card_test.dart`
  - Test name: `testWidgets('displays rule number, name, level, and description')`
  - Create a test Rule fixture. Render `RuleCard(rule: ..., onTap: () {})` inside MaterialApp > Scaffold.
  - Assert: find "1.1.1", "Non-text Content", "Level A" (or "A"), and the description text.

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Implement RuleCard
  - Location: `lib/widgets/rule_card.dart`
  - StatelessWidget taking `Rule rule` and `VoidCallback? onTap`.
  - Card layout showing rule number, name, level badge (e.g., a small Chip or Container with "Level A"), and description.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: RuleCard displays rule info"

---

## Behavior 8: SectionScreen lists Rule 1.1.1 with name and summary

**Given** SectionScreen rendered for the "Text Alternatives" section
**When** the screen is displayed
**Then** Rule 1.1.1 "Non-text Content" is visible with its level and description

- [ ] **RED**: Write failing test
  - Location: `test/screens/section_screen_test.dart`
  - Test name: `testWidgets('displays Rule 1.1.1 with name and summary')`
  - Render `MaterialApp(home: SectionScreen(section: wcagPrinciples[0].sections[0]))`.
  - Assert: find "1.1.1", "Non-text Content", the level indicator, and the description text.

- [ ] **RUN**: Confirm test FAILS (SectionScreen body is minimal from Behavior 6)

- [ ] **GREEN**: Complete SectionScreen implementation
  - AppBar title: section name ("Text Alternatives").
  - Body: ListView of RuleCard widgets for each rule in `section.rules`.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: SectionScreen lists rules"

---

## Behavior 9: Tapping Rule 1.1.1 navigates to a Rule Detail placeholder screen

**Given** SectionScreen is displayed for Text Alternatives
**When** the user taps Rule 1.1.1
**Then** the app navigates to a placeholder Rule Detail screen showing the rule name

- [ ] **RED**: Write failing test
  - Location: `test/screens/section_screen_test.dart`
  - Test name: `testWidgets('tapping Rule 1.1.1 navigates to Rule Detail screen')`
  - Tap on "Non-text Content", `pumpAndSettle()`.
  - Assert: a new screen is visible with "Non-text Content" in the AppBar (or body). The SectionScreen content is replaced.

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Wire RuleCard onTap in SectionScreen to `Navigator.push` to a placeholder Scaffold with `AppBar(title: Text(rule.name))` and a body `Center(child: Text('Rule detail coming soon'))`.
  - Note: Do NOT create a separate RuleDetailScreen file yet -- that is Slice 3. Use an inline placeholder Scaffold, same pattern as the original DashboardScreen placeholder.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: navigate from SectionScreen to Rule Detail placeholder"

---

## Behavior 10: Back navigation works at every level

**Given** the user has navigated Dashboard -> PrincipleScreen -> SectionScreen
**When** the user taps back on each screen
**Then** they return to the previous screen at each level

- [ ] **RED**: Write failing test
  - Location: `test/screens/principle_screen_test.dart`
  - Test name: `testWidgets('back button returns to previous screen')`
  - Render `MaterialApp(home: DashboardScreen())`. Tap Perceivable, pumpAndSettle. Tap the back button (find `Icons.arrow_back` or use `NavigatorObserver` or simply find the BackButton), pumpAndSettle. Assert DashboardScreen content is visible again (e.g., find "WCAG 2.2 Accessibility Demo" AppBar title).
  - Note: Flutter's AppBar adds a back button automatically when pushed onto a Navigator. Tap via `find.byTooltip('Back')` which is the default tooltip for the back button.

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: This should already work because Flutter provides the back button automatically for pushed routes. If the test fails, it is likely a test setup issue, not an implementation issue.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "test: verify back navigation"

---

## Behavior 11: Wire DashboardScreen to use real PrincipleScreen

**Given** the DashboardScreen currently navigates to a placeholder Scaffold
**When** the user taps Perceivable
**Then** it should navigate to the real PrincipleScreen (not the placeholder)

- [ ] **RED**: Update existing test in `test/screens/dashboard_screen_test.dart`
  - Modify the test `'tapping Perceivable card navigates to Principle screen'` to assert that PrincipleScreen content is visible (e.g., find "Text Alternatives" which is a section within Perceivable).
  - This test should FAIL because DashboardScreen still uses the placeholder.

- [ ] **RUN**: Confirm test FAILS

- [ ] **GREEN**: Update `lib/screens/dashboard_screen.dart`
  - Import `PrincipleScreen`.
  - Replace the placeholder Scaffold in `_navigateToPrinciple` with `PrincipleScreen(principle: principle)`.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Clean up -- remove the inline Scaffold builder from DashboardScreen.

- [ ] **COMMIT**: "feat: DashboardScreen navigates to real PrincipleScreen"

---

## Edge Cases (LOW risk -- minimal)

### Empty sections list
- [ ] **RED**: Test -- PrincipleScreen with a principle that has zero sections shows an empty state
  - Location: `test/screens/principle_screen_test.dart`
  - Test name: `testWidgets('shows empty state when principle has no sections')`
  - Create a test Principle with empty sections list. Assert no SectionCard is rendered and optionally a "No sections" message appears. (Or simply assert the ListView is present but empty -- keep it simple.)
- [ ] **GREEN -> REFACTOR**: Add a minimal empty state if desired, or accept the empty ListView as-is.

### RuleCard calls onTap when tapped
- [ ] **RED**: Test -- RuleCard fires onTap callback
  - Location: `test/widgets/rule_card_test.dart`
  - Test name: `testWidgets('calls onTap when tapped')`
  - Track via boolean flag, tap, assert.
- [ ] **GREEN -> REFACTOR**: Should already work if InkWell is wired correctly.

- [ ] **COMMIT**: "test: edge cases for Slice 2"

---

## Final Check

- [ ] **Run full test suite**: `flutter test` -- all tests pass
- [ ] **Review test names**: Read them top to bottom -- do they describe the navigation drill-down clearly?
- [ ] **Review implementation**: No dead code, no unused imports, no placeholder left in DashboardScreen

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| SectionCard widget | 4 | |
| RuleCard widget | 2 | |
| PrincipleScreen | 4 | |
| SectionScreen | 2 | |
| DashboardScreen (updated) | 1 | |
| Edge cases | 2 | |
| **Total** | **~15** | |
