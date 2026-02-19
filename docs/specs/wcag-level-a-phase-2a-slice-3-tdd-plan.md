# TDD Plan: WCAG Level A Phase 2a — Slice 3 (Section 2.3 Seizures and Physical Reactions)

## Execution Instructions

Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with WARNING and move to the next independent step.

## Context

- **Source**: `docs/specs/wcag-level-a-phase-2a-operable-keyboard-timing.md`
- **Slice**: Slice 3 — Section 2.3 Seizures and Physical Reactions (rule 2.3.1 only)
- **Acceptance Criteria**:
  1. `lib/demos/three_flashes_demos.dart` exists and exports `final List<DemoScenario> threeFlashesDemos` with exactly 2 scenarios
  2. Scenario 1 ("Rapidly flashing widget"): bad widget uses `AnimationController` flashing > 3 times/sec; good widget flashes < 3 times/sec; both `StatefulWidget`-based with `SingleTickerProviderStateMixin`
  3. Scenario 2 ("Ignoring reduced motion preference"): bad widget flashes without checking `MediaQuery.of(context).disableAnimations`; good widget checks it in the closure and returns a static fallback when the preference is enabled
  4. All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation`
  5. `lib/data/wcag_data.dart` Section 2.3 has `rules:` populated with Rule 2.3.1 ("Three Flashes or Below Threshold", `threeFlashesDemos`)
  6. `test/demos/three_flashes_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
  7. `test/data/wcag_data_test.dart` has a test verifying Section 2.3 has 1 rule with number 2.3.1 and 2 scenarios

---

## Codebase Analysis

### File Structure

- **New implementation**: `lib/demos/three_flashes_demos.dart`
- **New test**: `test/demos/three_flashes_demos_test.dart`
- **Modified (wiring)**: `lib/data/wcag_data.dart` — add import and populate Section 2.3 `rules:`
- **Modified (test extension)**: `test/data/wcag_data_test.dart` — add Section 2.3 wiring test
- **Reference implementation**: `lib/demos/timing_adjustable_demos.dart` (StatefulWidget + initState pattern)
- **Reference test**: `test/demos/timing_adjustable_demos_test.dart` (3-test group pattern)
- **Models**: `lib/data/models.dart` (DemoScenario, Rule, Section)

### Test Infrastructure

- Framework: `flutter_test`
- Run command: `flutter test`
- Test location convention: `test/demos/{rule_name}_demos_test.dart`
- Pattern: a single `group('... Demos', () { ... })` containing exactly 3 tests — count, non-null widgets (with `reason:`), non-empty strings
- Existing data test file to extend: `test/data/wcag_data_test.dart`

### Module Boundaries

- `lib/demos/three_flashes_demos.dart` may only import from `data/` (for `DemoScenario`)
- Must NOT import from `screens/` or `widgets/`
- Permitted imports: `package:flutter/material.dart`, `package:wcag_accessibility_demo/data/models.dart`

### Key Wiring Details

- Section 2.3 is currently a shell at `wcagPrinciples[1].sections[2]` in `wcag_data.dart` — it has no `rules:` key yet
- The new Rule entry needs: `id: 'r2_3_1'`, `number: '2.3.1'`, `name: 'Three Flashes or Below Threshold'`, `level: 'A'`, `scenarios: threeFlashesDemos`

---

## Behavior 1: Demo file exists and exports exactly 2 scenarios

**Given** a new file `lib/demos/three_flashes_demos.dart` is created
**When** `threeFlashesDemos` is imported in a test
**Then** the list has a length of 2

- [x] **RED**: Write failing test
  - Location: `test/demos/three_flashes_demos_test.dart`
  - Create the file with the group and this first test only
  - Test name: `'defines exactly 2 demo scenarios'`
  - Body: `expect(threeFlashesDemos.length, 2);`
  - Import: `package:wcag_accessibility_demo/demos/three_flashes_demos.dart`
  - The file does not exist yet, so the test will fail to compile — that is the expected RED state

- [x] **RUN**: Confirm test FAILS (compilation error because the file does not exist)

- [x] **GREEN**: Create `lib/demos/three_flashes_demos.dart`
  - Add the required imports: `package:flutter/material.dart`, `package:wcag_accessibility_demo/data/models.dart`
  - Add two stub `DemoScenario` entries to `threeFlashesDemos` — titles only, with placeholder `badCode`/`goodCode`/`explanation` strings and `badWidget`/`goodWidget` returning a minimal widget (e.g., `SizedBox.shrink()`)
  - This satisfies the count of 2 without any implementation detail yet

- [x] **RUN**: Confirm test PASSES

- [x] **REFACTOR**: None needed at this stage — stubs are intentionally minimal

- [x] **COMMIT**: `feat: scaffold three_flashes_demos with 2 stub scenarios`

---

## Behavior 2: All scenarios have non-null widget builders

**Given** the `threeFlashesDemos` list with 2 entries
**When** each scenario's `badWidget` and `goodWidget` fields are read
**Then** neither is null

- [x] **RED**: Add the second test to `test/demos/three_flashes_demos_test.dart`
  - Test name: `'all scenarios have non-null widget builders'`
  - Body: iterate `threeFlashesDemos`, call `expect(scenario.badWidget, isNotNull, reason: '...')` and same for `goodWidget`
  - The stub from Behavior 1 already returns non-null closures, so this test passes immediately — but write it now so the pattern is locked in before implementing the real widgets

- [x] **RUN**: Confirm test PASSES (stubs already satisfy this — that is fine; the test documents the required shape)

- [x] **GREEN**: No implementation change needed — the stubs from Behavior 1 satisfy this

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: `test: assert widget builders non-null for three_flashes_demos`

---

## Behavior 3: All scenarios have non-empty code and explanation strings

**Given** the `threeFlashesDemos` list with 2 entries
**When** each scenario's `badCode`, `goodCode`, and `explanation` fields are read
**Then** none of the strings is empty

- [x] **RED**: Add the third test to `test/demos/three_flashes_demos_test.dart`
  - Test name: `'all scenarios have non-empty code and explanation'`
  - Body: iterate `threeFlashesDemos`, assert `scenario.badCode.isNotEmpty`, `scenario.goodCode.isNotEmpty`, `scenario.explanation.isNotEmpty`
  - The placeholder strings from Behavior 1 are non-empty, so this passes — write it now to lock in the contract before replacing stubs

- [x] **RUN**: Confirm test PASSES

- [x] **GREEN**: No implementation change needed yet

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: `test: assert non-empty strings for three_flashes_demos`

---

## Behavior 4: Scenario 1 — "Rapidly flashing widget" has real bad and good widgets

**Given** demo scenario 1 ("Rapidly flashing widget")
**When** `badWidget` is called, it returns a `StatefulWidget` that flashes more than 3 times per second
**When** `goodWidget` is called, it returns a `StatefulWidget` that flashes fewer than 3 times per second
**Then** both widgets use `AnimationController` with `SingleTickerProviderStateMixin`

The tests already cover non-null and non-empty — this behavior is driven by replacing the stub with the real implementation and keeping all 3 tests green.

- [x] **RED**: The 3 existing tests are the harness. The RED state was established in Behavior 1. Now run `flutter test test/demos/three_flashes_demos_test.dart` to confirm all 3 pass before making changes

- [x] **GREEN**: Replace the scenario 1 stub in `lib/demos/three_flashes_demos.dart` with real implementations
  - Bad widget class (`_BadFlashingWidget`): `StatefulWidget` with `SingleTickerProviderStateMixin`, `AnimationController` with `duration: Duration(milliseconds: 100)` and `repeat()` — this fires ~10 times/sec, well above the 3Hz WCAG threshold. Use `AnimatedBuilder` to toggle a colored `Container` visible/invisible on each tick (alternating using `animation.value > 0.5`)
  - Good widget class (`_GoodFlashingWidget`): same structure but `duration: Duration(milliseconds: 400)` — ~2.5 flashes/sec, below 3Hz threshold. Both must call `controller.dispose()` in `dispose()`
  - Update scenario 1's `badWidget` closure to return `const _BadFlashingWidget()` and `goodWidget` to return `const _GoodFlashingWidget()`
  - Replace placeholder `badCode` with a concise snippet showing the 100ms duration and `repeat()` call
  - Replace placeholder `goodCode` with a snippet showing the 400ms duration and `repeat()` call
  - Replace placeholder `explanation` with a meaningful string referencing WCAG 2.3.1 and the 3Hz threshold

- [x] **RUN**: Confirm all 3 tests in `three_flashes_demos_test.dart` PASS

- [x] **REFACTOR**: Ensure both private widget classes dispose their controllers. If `initState` and `dispose` are clean, no further refactoring needed.

- [x] **COMMIT**: `feat: implement scenario 1 - rapidly flashing widget for 2.3.1`

---

## Behavior 5: Scenario 2 — "Ignoring reduced motion preference" has real bad and good widgets

**Given** demo scenario 2 ("Ignoring reduced motion preference")
**When** `badWidget` closure is called, it returns a flashing `StatefulWidget` that never checks `MediaQuery`
**When** `goodWidget` closure is called with a `BuildContext`, it reads `MediaQuery.of(context).disableAnimations` in the closure body and either returns a flashing widget (when false) or a static `Column` with an icon and label (when true)
**Then** both widgets are non-null, all strings are non-empty (already asserted by the 3-test harness)

- [x] **RED**: All 3 tests remain the harness. Run `flutter test test/demos/three_flashes_demos_test.dart` to confirm still passing before changes

- [x] **GREEN**: Replace the scenario 2 stub in `lib/demos/three_flashes_demos.dart`
  - Bad widget class (`_BadReducedMotionWidget`): `StatefulWidget` with `SingleTickerProviderStateMixin` and `AnimationController.repeat()` — flashes an alert icon using `AnimatedBuilder`, never reads `MediaQuery`
  - Good widget: the `goodWidget` closure itself (not a StatefulWidget class) reads `MediaQuery.of(context).disableAnimations`. When `true`, the closure returns a static `Column` containing an `Icon` (e.g., `Icons.warning_amber`) and a `Text` label (e.g., `'Alert: motion reduced'`). When `false`, the closure returns a new `_GoodFlashingAlertWidget` (a `StatefulWidget` that flashes the icon using `AnimationController.repeat()`)
  - Update scenario 2's `badWidget` closure to return `const _BadReducedMotionWidget()`
  - Update scenario 2's `goodWidget` closure to: `(context) { final noMotion = MediaQuery.of(context).disableAnimations; if (noMotion) return ... static Column ...; return const _GoodFlashingAlertWidget(); }`
  - Replace `badCode` with a snippet showing an `AnimationController.repeat()` usage with no `MediaQuery` check
  - Replace `goodCode` with a snippet showing the `disableAnimations` check in the closure and the conditional return
  - Replace `explanation` with a meaningful string referencing WCAG 2.3.1, `prefers-reduced-motion`, and `MediaQuery.disableAnimations`

- [x] **RUN**: Confirm all 3 tests in `three_flashes_demos_test.dart` PASS

- [x] **REFACTOR**: Verify `_BadReducedMotionWidget` and any `_GoodFlashingAlertWidget` dispose their controllers. Extract shared duration constants if the two flash-rate values (`100ms`, `400ms`) appear more than twice.

- [x] **COMMIT**: `feat: implement scenario 2 - reduced motion preference for 2.3.1`

---

## Behavior 6: Section 2.3 in wcag_data.dart is wired with Rule 2.3.1

**Given** `lib/data/wcag_data.dart` currently has Section 2.3 as a shell (no `rules:` key)
**When** `threeFlashesDemos` is imported and added to a new Rule 2.3.1 entry in Section 2.3
**Then** `wcagPrinciples[1].sections[2].rules` has 1 rule with `number: '2.3.1'` and `scenarios.length == 2`

- [x] **RED**: Add a new test to `test/data/wcag_data_test.dart` inside the existing `group('WCAG Data Registry', ...)`:
  - Test name: `'Section 2.3 Seizures and Physical Reactions has rule 2.3.1 with 2 scenarios'`
  - Body:
    ```
    final section = wcagPrinciples[1].sections[2];
    expect(section.number, '2.3');
    expect(section.rules.length, 1);
    expect(section.rules[0].number, '2.3.1');
    expect(section.rules[0].name, 'Three Flashes or Below Threshold');
    expect(section.rules[0].level, 'A');
    expect(section.rules[0].scenarios.length, 2);
    ```
  - Run: this test fails because `sections[2].rules` is currently empty

- [x] **RUN**: Confirm the new test in `wcag_data_test.dart` FAILS

- [x] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add import: `import 'package:wcag_accessibility_demo/demos/three_flashes_demos.dart';`
  - Locate the Section 2.3 entry (currently at `wcagPrinciples[1].sections[2]` — the `Section(id: 's2_3', ...)` block)
  - Add a `rules:` parameter containing one `Rule` entry:
    - `id: 'r2_3_1'`
    - `number: '2.3.1'`
    - `name: 'Three Flashes or Below Threshold'`
    - `level: 'A'`
    - `description:` a concise explanation of the rule
    - `scenarios: threeFlashesDemos`

- [x] **RUN**: Confirm the new wcag_data test PASSES and all previously passing tests still PASS

- [x] **REFACTOR**: None needed — wiring follows the same pattern as Sections 2.1 and 2.2

- [x] **COMMIT**: `feat: wire rule 2.3.1 into wcag_data Section 2.3`

---

## Edge Cases

Risk level is LOW. The demo file pattern is well-established and the models are immutable value objects. The following minimal edge case check is sufficient.

### Always (low risk)

- [x] **RED**: In `test/demos/three_flashes_demos_test.dart`, verify the scenario titles are non-empty (this catches a stub that was never updated)
  - This can be added as a fourth test or folded into the existing strings test
  - Test name (if separate): `'all scenarios have non-empty titles'`
  - Body: `for (final scenario in threeFlashesDemos) { expect(scenario.title.isNotEmpty, isTrue); }`

- [x] **GREEN**: Titles are already set from Behavior 1's stubs and updated in Behaviors 4 and 5 — this should pass immediately

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: `test: assert non-empty titles for three_flashes_demos`

---

## Final Check

- [x] **Run full test suite**: `flutter test` — all tests pass (89 passing, up from 85)
  - Breakdown of new tests: 3 in `three_flashes_demos_test.dart` + 1 in `wcag_data_test.dart` = 4 new tests
  - Title edge case folded into the strings test (final count: 3+1=4)
- [x] **Review test names**: Test names describe the feature clearly without reading the implementation
- [x] **Review implementation**: Both `AnimationController` instances disposed; reduced-motion check is in the closure; no import from `screens/` or `widgets/`

---

## Test Summary

| Category | # Tests | Status |
|---|---|---|
| Demo file: scenario count | 1 | done |
| Demo file: non-null widget builders | 1 | done |
| Demo file: non-empty strings + titles (folded) | 1 | done |
| Data wiring: Section 2.3 rule and scenario count | 1 | done |
| **Total new tests** | **4** | done |

[X] Reviewed
