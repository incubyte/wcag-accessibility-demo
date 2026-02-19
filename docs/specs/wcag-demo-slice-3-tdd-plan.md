# TDD Plan: WCAG Demo App — Slice 3 (Rule Detail Screen with Demo Scenarios)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: Slice 3 spec (Rule Detail Screen with Demo Scenarios)
- **Risk**: LOW — happy path + 1-2 edge cases
- **Acceptance Criteria**:
  1. Rule Detail screen shows rule number (1.1.1), name (Non-text Content), conformance level (A), and a plain-language explanation
  2. Screen displays 4 demo scenarios in a vertical scroll
  3. Each scenario shows a bad-practice block with red accent containing a live widget and its source code below
  4. Each scenario shows a good-practice block with green accent containing a live widget and its source code below
  5. Code snippets render in monospaced font inside a shaded container
  6. Each scenario includes a brief explanation of what a screen reader user experiences
  7. Image assets used in demos are bundled locally in the assets/ folder

## Codebase Analysis

### File Structure
- Implementation (new files):
  - `lib/widgets/code_snippet_view.dart`
  - `lib/widgets/demo_scenario_block.dart`
  - `lib/screens/rule_detail_screen.dart`
  - `lib/demos/non_text_content_demos.dart`
  - `assets/sample_image.png`
- Implementation (modified):
  - `lib/data/wcag_data.dart` — wire demo scenarios into Rule 1.1.1
  - `lib/screens/section_screen.dart` — replace placeholder navigation with real RuleDetailScreen
  - `pubspec.yaml` — register assets/ folder
- Tests (new):
  - `test/widgets/code_snippet_view_test.dart`
  - `test/widgets/demo_scenario_block_test.dart`
  - `test/screens/rule_detail_screen_test.dart`
  - `test/demos/non_text_content_demos_test.dart`

### Test Infrastructure
- Framework: `flutter_test` (widget tests via `testWidgets`)
- Run command: `flutter test`
- Convention: `group('WidgetName', () { testWidgets('behavior description', ...) })`
- Pattern: Wrap widget under test in `MaterialApp(home: Scaffold(body: ...))` for isolated widget tests; use `MaterialApp(home: ...)` for screen-level tests
- Existing: 34 tests passing across 10 test files

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `demos/` — owns bad/good widget builders. Depends on: (none)
- `widgets/` — owns CodeSnippetView, DemoScenarioBlock. Depends on: `data/`
- `screens/` — owns RuleDetailScreen. Depends on: `data/`, `widgets/`
- `data/` — owns models and wcag_data. Depends on: (none) — but wcag_data will import from `demos/` to wire scenario builders

### Build Order Rationale
Build bottom-up through the widget tree: CodeSnippetView (leaf) -> DemoScenarioBlock (composes CodeSnippetView) -> demo builders (provide content) -> RuleDetailScreen (composes everything) -> wire into SectionScreen navigation.

---

## Behavior 0: Asset setup (prerequisite)

Before any widget tests that use Image.asset, the asset must exist and be registered.

- [ ] **SETUP**: Create a sample PNG image at `assets/sample_image.png`
  - A simple 100x100 solid-color PNG is sufficient. Use any method to create it (e.g., copy a minimal PNG, or generate one).

- [ ] **SETUP**: Update `pubspec.yaml` to register the assets folder
  - Under `flutter:` section, add:
    ```yaml
    assets:
      - assets/
    ```

- [ ] **VERIFY**: Run `flutter pub get` to confirm no pubspec errors

- [ ] **COMMIT**: "chore: add sample image asset and register in pubspec"

---

## Behavior 1: CodeSnippetView renders code text in monospaced font inside a shaded container

This is the leaf widget. Build it first since DemoScenarioBlock will use it.

**Given** a code string like `Image.asset('assets/sample_image.png')`
**When** CodeSnippetView is rendered with that code
**Then** the code text is visible, displayed in a monospaced font, inside a container with a background color

- [ ] **RED**: Write failing test
  - Location: `test/widgets/code_snippet_view_test.dart`
  - Test name: `testWidgets('displays code text in monospaced font inside shaded container')`
  - Render `CodeSnippetView(code: 'Image.asset(...)')` inside MaterialApp > Scaffold > body.
  - Assert: `find.text('Image.asset(...)')` findsOneWidget.
  - Find the Text widget, assert its style has `fontFamily` containing `monospace` (or a known monospace family like `'Courier'` or `'RobotoMono'`). Use `tester.widget<Text>(find.text(...))` to inspect the style.
  - Find a Container (or DecoratedBox) ancestor of the Text and assert it has a non-null background color (shaded). Use `find.ancestor(of: find.text(...), matching: find.byType(Container))`.

- [ ] **RUN**: Confirm test FAILS (CodeSnippetView does not exist)

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/widgets/code_snippet_view.dart`
  - A StatelessWidget taking `String code`.
  - Build: a Container with padding, a grey-shaded background (e.g., `Colors.grey.shade100`), rounded corners, containing a Text widget with monospace fontFamily and small font size.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: CodeSnippetView renders monospaced code in shaded container"

---

## Behavior 2: DemoScenarioBlock shows bad-practice and good-practice sections with colored accents

This widget composes CodeSnippetView and displays a scenario title, bad block (red accent), good block (green accent), and explanation.

**Given** a DemoScenario with title, badWidget, goodWidget, badCode, goodCode, and explanation
**When** DemoScenarioBlock is rendered
**Then** the title is visible, a red-accented section contains the bad widget and its code, a green-accented section contains the good widget and its code, and the explanation is visible

- [ ] **RED**: Write failing test
  - Location: `test/widgets/demo_scenario_block_test.dart`
  - Test name: `testWidgets('displays scenario title, bad block with red accent, good block with green accent, and explanation')`
  - Create a test DemoScenario with:
    - `title: 'Image semanticLabel'`
    - `badWidget: (context) => Text('bad widget')` (simple stand-in)
    - `goodWidget: (context) => Text('good widget')`
    - `badCode: 'Image.asset("img.png")'`
    - `goodCode: 'Image.asset("img.png", semanticLabel: "A cat")'`
    - `explanation: 'Screen reader announces nothing vs image description'`
  - Render `DemoScenarioBlock(scenario: testScenario)` in MaterialApp > Scaffold > SingleChildScrollView (it may be tall).
  - Assert:
    - `find.text('Image semanticLabel')` findsOneWidget (title)
    - `find.text('bad widget')` findsOneWidget (live bad widget rendered)
    - `find.text('good widget')` findsOneWidget (live good widget rendered)
    - `find.text('Image.asset("img.png")')` findsOneWidget (bad code snippet)
    - `find.text('Image.asset("img.png", semanticLabel: "A cat")')` findsOneWidget (good code snippet)
    - `find.text('Screen reader announces nothing vs image description')` findsOneWidget (explanation)
    - Find two Container widgets with red-ish and green-ish decoration. Use `find.byWidgetPredicate` to locate containers whose BoxDecoration has a red/green color or border.

- [ ] **RUN**: Confirm test FAILS (DemoScenarioBlock does not exist)

- [ ] **GREEN**: Implement minimum code
  - Location: `lib/widgets/demo_scenario_block.dart`
  - A StatelessWidget taking `DemoScenario scenario`.
  - Build a Column containing:
    - Scenario title as a heading Text
    - "Bad Practice" label + Container with red-tinted border/background, containing the `scenario.badWidget!(context)` and a `CodeSnippetView(code: scenario.badCode)`
    - "Good Practice" label + Container with green-tinted border/background, containing the `scenario.goodWidget!(context)` and a `CodeSnippetView(code: scenario.goodCode)`
    - Explanation Text at the bottom
  - Use `Colors.red.shade50` / `Colors.red.shade200` for bad accent, `Colors.green.shade50` / `Colors.green.shade200` for good accent.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Extract the bad/good block into a private helper method if the Column is getting long (e.g., `_buildPracticeBlock(String label, Color accentColor, Widget? widget, String code)`).

- [ ] **COMMIT**: "feat: DemoScenarioBlock shows bad/good practice with colored accents"

---

## Behavior 3: Demo widget builders for Non-text Content scenarios

Build the 4 demo scenario definitions. These are pure data + widget builders with no external dependencies.

**Given** the `nonTextContentDemos` list is imported
**When** it is accessed
**Then** it contains 4 DemoScenario objects with correct titles, non-null widget builders, non-empty code strings, and non-empty explanations

- [ ] **RED**: Write failing test
  - Location: `test/demos/non_text_content_demos_test.dart`
  - Test name: `test('nonTextContentDemos contains 4 scenarios with required fields')`
  - Import `nonTextContentDemos` from `lib/demos/non_text_content_demos.dart`.
  - Assert: `nonTextContentDemos.length == 4`.
  - Assert each scenario has: non-empty title, non-null badWidget, non-null goodWidget, non-empty badCode, non-empty goodCode, non-empty explanation.
  - Assert specific titles: 'Image semanticLabel', 'Icon semantic label', 'IconButton tooltip', 'Decorative image exclusion' (or similar -- match the spec).

- [ ] **RUN**: Confirm test FAILS (file does not exist)

- [ ] **GREEN**: Implement the demo definitions
  - Location: `lib/demos/non_text_content_demos.dart`
  - Define `final List<DemoScenario> nonTextContentDemos = [...]` containing 4 scenarios:
    1. **Image semanticLabel** — bad: `Image.asset('assets/sample_image.png')`, good: `Image.asset('assets/sample_image.png', semanticLabel: 'A sample image')`
    2. **Icon semantic label** — bad: `Icon(Icons.favorite)`, good: `Icon(Icons.favorite, semanticLabel: 'Favorite')`
    3. **IconButton tooltip** — bad: `IconButton(icon: Icon(Icons.delete), onPressed: () {})`, good: same + `tooltip: 'Delete item'`
    4. **Decorative image exclusion** — bad: `Image.asset('assets/sample_image.png')` (announced by screen reader), good: `Image.asset('assets/sample_image.png', excludeFromSemantics: true)`
  - Each scenario has corresponding badCode/goodCode as String literals and an explanation string.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: non-text content demo scenario definitions"

---

## Behavior 4: Demo widget builders actually render without errors

Verify that each bad and good widget builder can be rendered inside a widget tree without throwing.

**Given** each of the 4 demo scenarios
**When** its badWidget and goodWidget builders are called inside a MaterialApp
**Then** they render without errors

- [ ] **RED**: Write failing test (or these may pass immediately if Behavior 3 is correct)
  - Location: `test/demos/non_text_content_demos_test.dart`
  - Test name: `testWidgets('all demo widget builders render without errors')`
  - Loop through `nonTextContentDemos`. For each scenario, pump `MaterialApp(home: Scaffold(body: Column(children: [Builder(builder: scenario.badWidget!), Builder(builder: scenario.goodWidget!)])))`.
  - Assert: `tester.takeException()` is null after each pump.
  - Note: Image.asset will fail in tests without a real file. Use `createTestImage` or mock the image provider. The simplest approach: in the test setUp, use `tester.binding` to provide a fake image. OR, accept that Image.asset in tests shows a placeholder/error and just verify no uncaught exception. The standard Flutter test approach is to NOT worry about asset loading in unit tests -- `Image.asset` renders an empty SizedBox when the asset is not found in test, which is fine.

- [ ] **RUN**: Confirm test result (may need adjustment for asset handling in tests)

- [ ] **GREEN**: Fix any rendering issues in the demo builders. If Image.asset causes issues in tests, the builders should still not throw -- Flutter test handles missing assets gracefully.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "test: demo widget builders render without errors"

---

## Behavior 5: RuleDetailScreen displays rule metadata (number, name, level, explanation)

**Given** a Rule with number "1.1.1", name "Non-text Content", level "A", and a description
**When** RuleDetailScreen is rendered with that rule
**Then** the rule number, name, conformance level, and description are all visible

- [ ] **RED**: Write failing test
  - Location: `test/screens/rule_detail_screen_test.dart`
  - Test name: `testWidgets('displays rule number, name, conformance level, and description')`
  - Create a test Rule (from wcagPrinciples[0].sections[0].rules[0], or a hand-built fixture with empty scenarios for now).
  - Render `MaterialApp(home: RuleDetailScreen(rule: testRule))`.
  - Assert: find "1.1.1", "Non-text Content", text containing "A" (level badge), and the description text.

- [ ] **RUN**: Confirm test FAILS (RuleDetailScreen does not exist)

- [ ] **GREEN**: Implement minimum RuleDetailScreen
  - Location: `lib/screens/rule_detail_screen.dart`
  - StatelessWidget taking `Rule rule`.
  - Scaffold with AppBar title showing rule name.
  - Body: a SingleChildScrollView containing a Column with rule number, name, level badge, and description displayed at the top.
  - Do NOT add demo scenario rendering yet -- that is Behavior 7.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: RuleDetailScreen displays rule metadata"

---

## Behavior 6: RuleDetailScreen displays demo scenarios in a vertical scroll

**Given** a Rule with 4 demo scenarios attached
**When** RuleDetailScreen is rendered
**Then** all 4 scenario titles are visible in a scrollable view, each with bad/good blocks

- [ ] **RED**: Write failing test
  - Location: `test/screens/rule_detail_screen_test.dart`
  - Test name: `testWidgets('displays all demo scenarios with bad and good practice blocks')`
  - Create a test Rule with 2 simple DemoScenarios (using inline WidgetBuilders that return simple Text widgets -- keep it lightweight). Using 2 is sufficient to prove the list works; no need to test all 4 here.
  - Render `MaterialApp(home: RuleDetailScreen(rule: testRule))`.
  - Assert: both scenario titles are found. Assert "Bad Practice" and "Good Practice" labels appear (at least 2 of each, one per scenario). Scroll if needed using `tester.scrollUntilVisible`.

- [ ] **RUN**: Confirm test FAILS (RuleDetailScreen does not render scenarios yet)

- [ ] **GREEN**: Add scenario rendering to RuleDetailScreen
  - In the body Column, after the rule metadata, iterate over `rule.scenarios` and render a `DemoScenarioBlock(scenario: scenario)` for each.
  - Wrap everything in a SingleChildScrollView for vertical scrolling.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Consider adding spacing/dividers between scenarios for visual clarity.

- [ ] **COMMIT**: "feat: RuleDetailScreen renders demo scenario blocks"

---

## Behavior 7: Wire demo scenarios into wcag_data.dart for Rule 1.1.1

**Given** wcag_data.dart currently defines Rule 1.1.1 with an empty scenarios list
**When** nonTextContentDemos is wired in
**Then** `wcagPrinciples[0].sections[0].rules[0].scenarios` contains 4 scenarios

- [ ] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart` (add to existing file)
  - Test name: `test('Rule 1.1.1 has 4 demo scenarios')`
  - Assert: `wcagPrinciples[0].sections[0].rules[0].scenarios.length == 4`.
  - Assert first scenario title is 'Image semanticLabel' (or whatever title was used).

- [ ] **RUN**: Confirm test FAILS (scenarios list is currently empty)

- [ ] **GREEN**: Update `lib/data/wcag_data.dart`
  - Import `nonTextContentDemos` from `lib/demos/non_text_content_demos.dart`.
  - Set the Rule 1.1.1 `scenarios: nonTextContentDemos`.
  - Note on boundaries: `data/` importing from `demos/` -- this is the one cross-boundary import needed to wire content. The `demos/` module has no dependencies of its own, so this does not create a cycle.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: wire non-text content demos into wcag_data"

---

## Behavior 8: SectionScreen navigates to real RuleDetailScreen instead of placeholder

**Given** SectionScreen currently pushes an inline placeholder Scaffold for rule detail
**When** the user taps Rule 1.1.1
**Then** it navigates to the real RuleDetailScreen showing rule metadata and demo scenarios

- [ ] **RED**: Update existing test in `test/screens/section_screen_test.dart`
  - Modify (or add) a test: `testWidgets('tapping rule navigates to RuleDetailScreen with rule info')`
  - After tapping "Non-text Content" and pumpAndSettle, assert that RuleDetailScreen-specific content is visible -- e.g., find the rule description text, or `find.byType(RuleDetailScreen)`.
  - The existing test asserts `find.byType(SectionScreen), findsNothing` which should still pass. Add an additional assertion for RuleDetailScreen presence.

- [ ] **RUN**: Confirm test FAILS (still navigates to placeholder)

- [ ] **GREEN**: Update `lib/screens/section_screen.dart`
  - Import `RuleDetailScreen`.
  - Replace the inline placeholder Scaffold in `_navigateToRuleDetail` with `RuleDetailScreen(rule: rule)`.

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Remove the old `_navigateToRuleDetail` method body entirely; replace with the one-liner push to RuleDetailScreen.

- [ ] **COMMIT**: "feat: SectionScreen navigates to real RuleDetailScreen"

---

## Edge Cases (LOW risk)

### DemoScenarioBlock handles null widget builders gracefully
- [ ] **RED**: Test -- DemoScenarioBlock renders without crashing when badWidget or goodWidget is null
  - Location: `test/widgets/demo_scenario_block_test.dart`
  - Test name: `testWidgets('renders without error when widget builders are null')`
  - Create a DemoScenario with `badWidget: null, goodWidget: null` but valid code strings.
  - Assert: code snippets are still visible, no exception thrown.
- [ ] **GREEN -> REFACTOR**: In DemoScenarioBlock, guard with `if (scenario.badWidget != null)` before calling the builder. Show only the code snippet when the builder is null.

### RuleDetailScreen works with zero scenarios
- [ ] **RED**: Test -- RuleDetailScreen renders correctly when rule has no scenarios
  - Location: `test/screens/rule_detail_screen_test.dart`
  - Test name: `testWidgets('renders rule metadata even with no demo scenarios')`
  - Create a Rule with empty scenarios list. Render and assert rule metadata is still visible.
- [ ] **GREEN -> REFACTOR**: Should already work since iterating over empty list produces nothing.

- [ ] **COMMIT**: "test: edge cases for Slice 3"

---

## Final Check

- [ ] **Run full test suite**: `flutter test` -- all tests pass (previous 34 + new tests)
- [ ] **Review test names**: Read them top to bottom -- do they describe the Rule Detail feature clearly?
- [ ] **Review implementation**: No dead code, no placeholder text remaining in SectionScreen, assets registered correctly
- [ ] **Verify module boundaries**: `demos/` imports nothing from other app modules; `widgets/` imports only from `data/`; `screens/` imports from `data/` and `widgets/`; `data/wcag_data.dart` imports from `demos/` (acceptable one-way wiring)

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| CodeSnippetView widget | 1 | |
| DemoScenarioBlock widget | 2 (core + null builders) | |
| Demo builders (non_text_content) | 2 (data structure + rendering) | |
| RuleDetailScreen | 3 (metadata + scenarios + empty) | |
| wcag_data wiring | 1 | |
| SectionScreen navigation (updated) | 1 | |
| **Total** | **~10** | |
