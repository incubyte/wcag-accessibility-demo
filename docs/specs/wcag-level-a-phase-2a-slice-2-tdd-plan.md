# TDD Plan: WCAG Level A Phase 2a — Slice 2 (Section 2.2 Enough Time)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: `docs/specs/wcag-level-a-phase-2a-operable-keyboard-timing.md`
- **Slice**: Slice 2 — Section 2.2 Enough Time (rules 2.2.1 and 2.2.2, 4 scenarios)
- **Acceptance Criteria**:
  1. `lib/demos/timing_adjustable_demos.dart` exports `timingAdjustableDemos` with exactly 2 scenarios
  2. Scenario 1 ("Auto-logout with no warning"): bad = countdown Timer, no warning; good = countdown Timer with 20s warning and "Extend time" button
  3. Scenario 2 ("Auto-advancing carousel with no control"): bad = PageView auto-advances every 3s, no pause; good = same carousel with pause/play controls
  4. `lib/demos/pause_stop_hide_demos.dart` exports `pauseStopHideDemos` with exactly 2 scenarios
  5. Scenario 3 ("Auto-scrolling text with no pause"): bad = AnimationController scrolling ticker, no stop; good = same ticker with Pause button
  6. Scenario 4 ("Looping animation with no stop control"): bad = AnimatedContainer looping indefinitely; good = plays once or has a stop button
  7. All 4 scenarios: non-null badWidget/goodWidget closures, non-empty badCode/goodCode/explanation
  8. `lib/data/wcag_data.dart` Section 2.2 wired with Rule 2.2.1 (timingAdjustableDemos) and Rule 2.2.2 (pauseStopHideDemos)
  9. `test/demos/timing_adjustable_demos_test.dart` passes: count=2, widgets non-null, strings non-empty
  10. `test/demos/pause_stop_hide_demos_test.dart` passes: count=2, widgets non-null, strings non-empty
  11. `test/data/wcag_data_test.dart` extended: Section 2.2 has 2 rules (2.2.1, 2.2.2) with scenario counts (2, 2)

---

## Codebase Analysis

### File Structure
- New implementation files:
  - `lib/demos/timing_adjustable_demos.dart`
  - `lib/demos/pause_stop_hide_demos.dart`
- Modified file: `lib/data/wcag_data.dart` (add imports + rules: to Section 2.2)
- New test files:
  - `test/demos/timing_adjustable_demos_test.dart`
  - `test/demos/pause_stop_hide_demos_test.dart`
- Modified test file: `test/data/wcag_data_test.dart` (add Section 2.2 test)

### Related Files
- `lib/data/models.dart` — DemoScenario, Rule, Section types
- `lib/demos/keyboard_demos.dart` — canonical StatefulWidget-in-closure pattern (reference)
- `test/demos/keyboard_demos_test.dart` — canonical 3-test group pattern (reference)

### Test Infrastructure
- Framework: flutter_test
- Run command: `flutter test`
- Existing pattern: 3 tests per demo group — count, all widgets non-null (with `reason:`), all strings non-empty
- StatefulWidget demos: inner `_BadXxx`/`_GoodXxx` classes carry `SingleTickerProviderStateMixin` or `TickerProviderStateMixin` as needed; the closure simply returns `const _BadXxx()`. No `tester.pumpWidget` in demo tests — tests verify data shape only.

### Module Boundary
- `lib/demos/` may only import from `lib/data/` (for models)
- Must NOT import from `lib/screens/` or `lib/widgets/`
- Required imports for this slice:
  - `dart:async` (for Timer)
  - `package:flutter/material.dart`
  - `package:wcag_accessibility_demo/data/models.dart`

---

## Behavior 1: timing_adjustable_demos.dart — scenario count is 2

**Given** the file `lib/demos/timing_adjustable_demos.dart` does not yet exist
**When** the test imports `timingAdjustableDemos` and checks `.length`
**Then** the test fails with a compilation error (file not found)

- [x] **RED**: Write failing test
  - Location: `test/demos/timing_adjustable_demos_test.dart`
  - Test name: `'defines exactly 2 demo scenarios'`
  - Content: import `timing_adjustable_demos.dart`, group `'Timing Adjustable Demos'`, expect `timingAdjustableDemos.length` equals `2`
  - Run `flutter test test/demos/timing_adjustable_demos_test.dart` — expect compile error (file missing)

- [x] **RUN**: Confirm test FAILS (compilation error — target file does not exist)

- [x] **GREEN**: Create `lib/demos/timing_adjustable_demos.dart`
  - Import `dart:async`, `package:flutter/material.dart`, `package:wcag_accessibility_demo/data/models.dart`
  - Declare four private StatefulWidget classes (see Behaviors 2 and 3 for their content)
  - Export `final List<DemoScenario> timingAdjustableDemos` with exactly 2 `DemoScenario(...)` entries
  - Each entry must have non-null `badWidget` and `goodWidget` closures and non-empty string fields (required for Behaviors 2 and 3 to also pass immediately)
  - Implement the four StatefulWidget classes fully as part of making this test green — all four behaviors (1–3) share a single GREEN pass; do not stub with empty strings

- [x] **RUN**: Confirm `'defines exactly 2 demo scenarios'` PASSES

- [x] **REFACTOR**: Check that the four private widget classes are named clearly (`_BadAutoLogout`, `_GoodAutoLogout`, `_BadCarousel`, `_GoodCarousel`). Ensure no dead code or unused imports.

- [x] **COMMIT**: `feat: add timing_adjustable_demos.dart skeleton with 2 scenarios`

---

## Behavior 2: timingAdjustableDemos — all widget builders are non-null

**Given** `timing_adjustable_demos.dart` exists with 2 DemoScenario entries
**When** the test iterates and checks `scenario.badWidget` and `scenario.goodWidget`
**Then** both are non-null for every scenario

- [x] **RED**: Write failing test (add to same group in the same file)
  - Test name: `'all scenarios have non-null widget builders'`
  - Pattern: loop over `timingAdjustableDemos`, expect `scenario.badWidget isNotNull` with `reason: '${scenario.title} badWidget should not be null'` and same for `goodWidget`
  - If Behavior 1 GREEN left closures as null, this test now fails; otherwise it passes — either way, write the test before verifying

- [x] **RUN**: Confirm test result — fails if closures were stubbed null, passes if already implemented

- [x] **GREEN**: Ensure both `badWidget` and `goodWidget` closures are assigned in each DemoScenario
  - Scenario 1 ("Auto-logout with no warning"):
    - `badWidget`: closure returning `const _BadAutoLogout()` — a `StatefulWidget` using `dart:async` `Timer` that counts down from 30s and displays "Session timed out" when the timer fires, with no prior warning shown
    - `goodWidget`: closure returning `const _GoodAutoLogout()` — a `StatefulWidget` with a 30s countdown display; at 20s remaining a warning banner with an "Extend time" `ElevatedButton` appears; pressing it cancels the current Timer and resets the countdown to 30s
  - Scenario 2 ("Auto-advancing carousel with no control"):
    - `badWidget`: closure returning `const _BadCarousel()` — a `StatefulWidget` with a `PageController` and a `Timer.periodic` advancing every 3s through 3 pages, no pause UI
    - `goodWidget`: closure returning `const _GoodCarousel()` — same carousel with a pause/play `IconButton`; when paused the Timer is cancelled; when playing it is recreated

- [x] **RUN**: Confirm `'all scenarios have non-null widget builders'` PASSES

- [x] **REFACTOR**: None needed beyond what was done in Behavior 1.

- [x] **COMMIT**: `feat: implement _BadAutoLogout, _GoodAutoLogout, _BadCarousel, _GoodCarousel`

---

## Behavior 3: timingAdjustableDemos — all strings are non-empty

**Given** `timing_adjustable_demos.dart` has 2 scenarios with widget closures
**When** the test checks `badCode`, `goodCode`, and `explanation` for each scenario
**Then** all three strings are non-empty

- [x] **RED**: Write failing test (add to same group)
  - Test name: `'all scenarios have non-empty code and explanation'`
  - Pattern: loop over `timingAdjustableDemos`, expect `scenario.badCode.isNotEmpty isTrue`, `scenario.goodCode.isNotEmpty isTrue`, `scenario.explanation.isNotEmpty isTrue`

- [x] **RUN**: Confirm test FAILS if any string was left empty, passes otherwise

- [x] **GREEN**: Fill `badCode`, `goodCode`, and `explanation` for both scenarios
  - Scenario 1 `badCode`: indicative snippet showing Timer fired after 30s displaying "Session timed out" with no prior warning
  - Scenario 1 `goodCode`: indicative snippet showing countdown display with a warning banner at `_remaining <= 20` and "Extend time" button resetting the timer
  - Scenario 1 `explanation`: explain WCAG 2.2.1 — users must be warned before a time limit expires and given a way to extend it
  - Scenario 2 `badCode`: indicative snippet showing `Timer.periodic` advancing `_pageController.nextPage` with no pause mechanism
  - Scenario 2 `goodCode`: indicative snippet showing the same advance logic guarded by `_isPaused`, plus an `IconButton` toggling pause/play
  - Scenario 2 `explanation`: explain that auto-advancing content without user control violates WCAG 2.2.1 timing requirements

- [x] **RUN**: Confirm `'all scenarios have non-empty code and explanation'` PASSES

- [x] **RUN**: Run all three tests in the group — all 3 PASS

- [x] **REFACTOR**: Review `badCode`/`goodCode` strings — they should be concise, representative snippets (not the full class), similar in style to `keyboard_demos.dart` snippets.

- [x] **COMMIT**: `feat: add badCode, goodCode, explanation to timingAdjustableDemos`

---

## Behavior 4: pause_stop_hide_demos.dart — scenario count is 2

**Given** the file `lib/demos/pause_stop_hide_demos.dart` does not yet exist
**When** the test imports `pauseStopHideDemos` and checks `.length`
**Then** the test fails with a compilation error

- [x] **RED**: Write failing test
  - Location: `test/demos/pause_stop_hide_demos_test.dart`
  - Test name: `'defines exactly 2 demo scenarios'`
  - Content: import `pause_stop_hide_demos.dart`, group `'Pause Stop Hide Demos'`, expect `pauseStopHideDemos.length` equals `2`
  - Run `flutter test test/demos/pause_stop_hide_demos_test.dart` — expect compile error

- [x] **RUN**: Confirm test FAILS (compilation error)

- [x] **GREEN**: Create `lib/demos/pause_stop_hide_demos.dart`
  - Import `package:flutter/material.dart`, `package:wcag_accessibility_demo/data/models.dart`
  - Declare four private StatefulWidget classes (content detailed in Behaviors 5 and 6)
  - Export `final List<DemoScenario> pauseStopHideDemos` with exactly 2 `DemoScenario(...)` entries
  - As with timing file: implement all four widget classes fully so Behaviors 5 and 6 also pass immediately

- [x] **RUN**: Confirm `'defines exactly 2 demo scenarios'` PASSES

- [x] **REFACTOR**: Confirm private class names are clear (`_BadScrollingTicker`, `_GoodScrollingTicker`, `_BadLoopingAnimation`, `_GoodLoopingAnimation`).

- [x] **COMMIT**: `feat: add pause_stop_hide_demos.dart skeleton with 2 scenarios`

---

## Behavior 5: pauseStopHideDemos — all widget builders are non-null

**Given** `pause_stop_hide_demos.dart` exists with 2 DemoScenario entries
**When** the test iterates and checks `badWidget` and `goodWidget`
**Then** both are non-null for every scenario

- [x] **RED**: Write failing test (add to same group)
  - Test name: `'all scenarios have non-null widget builders'`
  - Same pattern as Behavior 2 — loop with `reason:` on each assertion

- [x] **RUN**: Confirm test result

- [x] **GREEN**: Ensure both closures are non-null in each DemoScenario
  - Scenario 3 ("Auto-scrolling text with no pause"):
    - `badWidget`: closure returning `const _BadScrollingTicker()` — a `StatefulWidget` mixing in `SingleTickerProviderStateMixin`; `AnimationController` repeats indefinitely driving a `SlideTransition` or `Transform.translate` on a `Text` ("Breaking news: No pause control available"); no UI control to stop it
    - `goodWidget`: closure returning `const _GoodScrollingTicker()` — same animation setup but includes a visible "Pause" `ElevatedButton`; pressing it calls `_controller.stop()`, pressing "Resume" calls `_controller.repeat()`
  - Scenario 4 ("Looping animation with no stop control"):
    - `badWidget`: closure returning `const _BadLoopingAnimation()` — a `StatefulWidget` mixing in `SingleTickerProviderStateMixin`; `AnimationController` repeats with `reverse: true` driving an `AnimatedBuilder` wrapping a `Container` that alternates size/color; no stop mechanism
    - `goodWidget`: closure returning `const _GoodLoopingAnimation()` — same container animation but plays `forward()` once (not `repeat`); a "Replay" `ElevatedButton` restarts it from the beginning; animation stops naturally at the end

- [x] **RUN**: Confirm `'all scenarios have non-null widget builders'` PASSES

- [x] **REFACTOR**: Verify both `AnimationController` widgets properly `dispose()` the controller in `dispose()` override — important for test environment cleanliness.

- [x] **COMMIT**: `feat: implement _BadScrollingTicker, _GoodScrollingTicker, _BadLoopingAnimation, _GoodLoopingAnimation`

---

## Behavior 6: pauseStopHideDemos — all strings are non-empty

**Given** `pause_stop_hide_demos.dart` has 2 scenarios with widget closures
**When** the test checks `badCode`, `goodCode`, and `explanation`
**Then** all three strings are non-empty for every scenario

- [x] **RED**: Write failing test (add to same group)
  - Test name: `'all scenarios have non-empty code and explanation'`
  - Same pattern as Behavior 3

- [x] **RUN**: Confirm test FAILS if any string is empty

- [x] **GREEN**: Fill all string fields
  - Scenario 3 `badCode`: indicative snippet showing `AnimationController` with `repeat()` and no stop mechanism
  - Scenario 3 `goodCode`: indicative snippet showing the same controller with `_controller.stop()` / `_controller.repeat()` toggled by a Pause button
  - Scenario 3 `explanation`: explain WCAG 2.2.2 — moving content that starts automatically must have a mechanism for users to pause, stop, or hide it
  - Scenario 4 `badCode`: indicative snippet showing `AnimationController` with `repeat(reverse: true)` and no stop UI
  - Scenario 4 `goodCode`: indicative snippet showing `_controller.forward()` called once, with a "Replay" button calling `_controller.reset()` then `forward()`
  - Scenario 4 `explanation`: explain that indefinitely looping animations with no stop control violate WCAG 2.2.2 and can distract users with cognitive or attention disabilities

- [x] **RUN**: Confirm `'all scenarios have non-empty code and explanation'` PASSES

- [x] **RUN**: Run all 3 tests in `pause_stop_hide_demos_test.dart` — all PASS

- [x] **REFACTOR**: Review code snippets for conciseness and accuracy.

- [x] **COMMIT**: `feat: add badCode, goodCode, explanation to pauseStopHideDemos`

---

## Behavior 7: wcag_data.dart — Section 2.2 wired with Rule 2.2.1 and Rule 2.2.2

**Given** `lib/data/wcag_data.dart` Section 2.2 has an empty `rules:` list (currently no `rules:` key at all)
**When** the test checks `wcagPrinciples[1].sections[1].rules`
**Then** the test finds 2 rules with numbers `'2.2.1'` and `'2.2.2'` and the correct scenario counts

- [x] **RED**: Write failing test (add to `test/data/wcag_data_test.dart` inside the existing `'WCAG Data Registry'` group)
  - Test name: `'Section 2.2 Enough Time has rules 2.2.1 and 2.2.2 with demos'`
  - Assert `section.number` is `'2.2'`
  - Assert `section.rules.length` equals `2`
  - Assert `section.rules[0].number` equals `'2.2.1'`, name equals `'Timing Adjustable'`, level equals `'A'`, scenarios length equals `2`
  - Assert `section.rules[1].number` equals `'2.2.2'`, name equals `'Pause, Stop, Hide'`, level equals `'A'`, scenarios length equals `2`
  - Run `flutter test test/data/wcag_data_test.dart` — expect failure (Section 2.2 has 0 rules)

- [x] **RUN**: Confirm test FAILS

- [x] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add two imports at the top (alongside existing imports):
    - `import 'package:wcag_accessibility_demo/demos/timing_adjustable_demos.dart';`
    - `import 'package:wcag_accessibility_demo/demos/pause_stop_hide_demos.dart';`
  - In the `Section(id: 's2_2', ...)` entry add `rules: [...]` with:
    - `Rule(id: 'r2_2_1', number: '2.2.1', name: 'Timing Adjustable', level: 'A', description: '...', scenarios: timingAdjustableDemos)`
    - `Rule(id: 'r2_2_2', number: '2.2.2', name: 'Pause, Stop, Hide', level: 'A', description: '...', scenarios: pauseStopHideDemos)`
  - Rule descriptions should be meaningful summaries of each criterion

- [x] **RUN**: Confirm the new Section 2.2 test PASSES

- [x] **RUN**: Run all tests in `test/data/wcag_data_test.dart` — all pre-existing tests must still PASS

- [x] **REFACTOR**: Confirm the two new Rule descriptions are clear and consistent in style with existing rule descriptions in the file.

- [x] **COMMIT**: `feat: wire Section 2.2 rules 2.2.1 and 2.2.2 into wcag_data.dart`

---

## Edge Cases

Risk level is LOW. Add the following tests, which are always required.

### Always (all risk levels)

- [x] **RED**: Add a test to `test/data/wcag_data_test.dart`
  - Test name: `'Section 2.2 total scenario count across all rules is 4'`
  - Pattern: fold over `wcagPrinciples[1].sections[1].rules`, sum `r.scenarios.length`, expect `4`
  - This mirrors the existing `'Section 2.1 total scenario count across all rules is 7'` test

- [ ] **GREEN -> REFACTOR**: No implementation change needed if Behavior 7 was done correctly — test should pass immediately; confirm and commit.

- [x] **COMMIT**: `test: Section 2.2 total scenario count edge case`

---

## Final Check

- [x] **Run full test suite**: `flutter test` — all tests pass, count is at least 88 (77 pre-existing + 3 for timing_adjustable + 3 for pause_stop_hide + 1 Section 2.2 rules + 1 Section 2.2 total = 85 minimum; pre-existing may already include some of these; confirm net new count)
- [x] **Review test names**: Read the test names in both new files and the wcag_data additions — do they describe the behaviors clearly without reading the implementation?
- [x] **Review implementation**: No `Timer` or `AnimationController` left running after `dispose()`. No imports from `screens/` or `widgets/`. All closures are non-null. Explanation strings describe the WCAG violation in plain language.

---

## Test Summary

| File | Tests | Behaviors Covered |
|------|-------|-------------------|
| `test/demos/timing_adjustable_demos_test.dart` | 3 | Count=2, widgets non-null, strings non-empty |
| `test/demos/pause_stop_hide_demos_test.dart` | 3 | Count=2, widgets non-null, strings non-empty |
| `test/data/wcag_data_test.dart` (additions) | 2 | Section 2.2 rules wired, total scenario count |
| **Total new** | **8** | |
| Pre-existing | 77 | |
| **Grand total** | **85+** | |

---

## Key Implementation Notes (for the executor)

**StatefulWidget pattern** (follow `keyboard_demos.dart` exactly):
- Each of the 4 inner widget classes is private (leading underscore), `const`-constructable, and defined at the top of the file above the exported list
- The closure in DemoScenario is `(context) => const _BadXxx()` — `const` is possible because the widget takes no constructor arguments
- `dispose()` must cancel any active `Timer` instances and call `_controller.dispose()` for `AnimationController` instances

**dart:async Timer usage** (for `timing_adjustable_demos.dart` only):
- `Timer` is from `dart:async` — add `import 'dart:async';` at the top of the file
- `Timer.periodic` for the carousel auto-advance; a one-shot `Timer` for the logout countdown
- Cancel timers in `dispose()`: `_timer?.cancel()`

**AnimationController usage** (for `pause_stop_hide_demos.dart`):
- Mixin is `SingleTickerProviderStateMixin` (one controller per widget class)
- `vsync: this` in the controller constructor
- The repeat-looping bad demo uses `_controller.repeat(reverse: true)`
- The once-forward good demo uses `_controller.forward()` in `initState()`

**No tester.pumpWidget in demo tests**: the test files only check data shape — they never pump the widgets. This is intentional and matches the established project convention.

[X] Reviewed
