# TDD Plan: WCAG Level A Phase 1 -- Slice 2 (Section 1.4 Distinguishable + 1.4.2 Placeholder)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: `docs/specs/wcag-level-a-phase-1-perceivable.md`
- **Slice**: Slice 2 -- Section 1.4 Distinguishable + 1.4.2 Placeholder
- **Risk**: LOW
- **Acceptance Criteria**:
  1. Section 1.4 appears in the Perceivable principle screen and navigates to a section screen listing rules 1.4.1 and 1.4.2
  2. Rule 1.4.1 "Use of Color" has 3 demo scenarios (error by color only, link by color only, status by color only) each showing bad/good widget, bad/good code, and explanation
  3. Rule 1.4.2 "Audio Control" appears as a placeholder rule with empty scenarios and a not-applicable description
  4. Dashboard auto-enables the Perceivable principle (already works via existing logic -- no new code needed)

## Codebase Analysis

### File Structure
- New files:
  - `lib/demos/use_of_color_demos.dart`
  - `test/demos/use_of_color_demos_test.dart`
- Modified files:
  - `lib/data/wcag_data.dart` -- add import and rules to Section 1.4
  - `test/data/wcag_data_test.dart` -- add test asserting Section 1.4 has rules 1.4.1 and 1.4.2

### Test Infrastructure
- Framework: flutter_test
- Run command: `flutter test`
- Existing tests: 61 passing
- Pattern: follow `test/demos/non_text_content_demos_test.dart` exactly for demo tests -- group name, 3 tests (count, non-null widget builders, non-empty code/explanation)
- Pattern for data wiring tests: follow existing group in `test/data/wcag_data_test.dart` -- add a new `test(...)` inside the existing `group('WCAG Data Registry', ...)` block

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `demos/` depends on: `data/` (for DemoScenario model) -- no other imports permitted
- `data/` depends on: `demos/` (for wiring scenarios into rules) -- import the new demo file at the top of `wcag_data.dart`
- No circular dependencies; `demos/` must not import from `screens/` or `widgets/`

---

## Behavior 1: Use of Color demo scenarios are defined

**Given** a new demo file for rule 1.4.1
**When** I import `useOfColorDemos`
**Then** it contains exactly 3 scenarios with non-null widget builders and non-empty code/explanation strings

- [ ] **RED**: Write failing test
  - Location: `test/demos/use_of_color_demos_test.dart`
  - Import `useOfColorDemos` from `package:wcag_accessibility_demo/demos/use_of_color_demos.dart`
  - Use the same group/test structure as `test/demos/non_text_content_demos_test.dart`:
    - `group('Use of Color Demos', () { ... })`
    - `test('defines exactly 3 demo scenarios')` -- assert `useOfColorDemos.length == 3`
    - `test('all scenarios have non-null widget builders')` -- loop, assert `badWidget` and `goodWidget` are not null (include `reason: '${scenario.title} ...'`)
    - `test('all scenarios have non-empty code and explanation')` -- loop, assert `badCode`, `goodCode`, `explanation` are non-empty

- [ ] **RUN**: Confirm all 3 tests FAIL (file does not exist yet -- import error is expected)

- [ ] **GREEN**: Create `lib/demos/use_of_color_demos.dart`
  - Import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
  - Export `final List<DemoScenario> useOfColorDemos` with 3 scenarios:
    1. Title: `'Error state indicated by color only'`
       - badWidget: `TextField` with a red border set only via `OutlineInputBorder` and `BorderSide(color: Colors.red)` -- no errorText, no icon
       - goodWidget: `TextField` with the same red border plus `InputDecoration(errorText: 'Required field')`
       - Explanation: Color-only error indicators are invisible to users who are colorblind. Adding error text or an icon ensures all users can understand the state.
    2. Title: `'Link distinguished by color only'`
       - badWidget: `Text('Click here', style: TextStyle(color: Colors.blue))` -- no underline
       - goodWidget: `Text('Click here', style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline))`
       - Explanation: Users who cannot distinguish colors may not recognise that text is a link. Adding underline provides a non-color cue.
    3. Title: `'Status indicator using color only'`
       - badWidget: A `Row` containing a `Container` colored green/red dot only (no text label)
       - goodWidget: A `Row` containing a colored dot AND a `Text` label (e.g., 'Online' / 'Offline')
       - Explanation: Status conveyed only by color is inaccessible. Pairing color with a text label ensures the status is perceivable without color vision.
  - Follow the exact structure of `lib/demos/non_text_content_demos.dart` -- top-level final list, each field present

- [ ] **RUN**: Confirm all 3 tests PASS

- [ ] **REFACTOR**: None needed -- straightforward data file

- [ ] **COMMIT**: `"feat: add Use of Color demo scenarios for rule 1.4.1"`

---

## Behavior 2: Section 1.4 has rules 1.4.1 and 1.4.2 wired in wcag_data

**Given** the wcag data registry
**When** I access Section 1.4 (index 3 of Principle 1)
**Then** it contains 2 rules: 1.4.1 with 3 scenarios and 1.4.2 with 0 scenarios and a not-applicable description

- [ ] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart`
  - Add inside the existing `group('WCAG Data Registry', () { ... })` block, after the existing Section 1.2 test
  - Test name: `test('Section 1.4 Distinguishable has rule 1.4.1 with demos and rule 1.4.2 as placeholder')`
  - Access `wcagPrinciples[0].sections[3]` (Section 1.4)
  - Assert `section.number == '1.4'`
  - Assert `section.rules.length == 2`
  - Assert `section.rules[0].number == '1.4.1'`
  - Assert `section.rules[0].name == 'Use of Color'`
  - Assert `section.rules[0].level == 'A'`
  - Assert `section.rules[0].scenarios.length == 3`
  - Assert `section.rules[1].number == '1.4.2'`
  - Assert `section.rules[1].name == 'Audio Control'`
  - Assert `section.rules[1].level == 'A'`
  - Assert `section.rules[1].scenarios.isEmpty == true`
  - Assert `section.rules[1].description.isNotEmpty == true`

- [ ] **RUN**: Confirm test FAILS (Section 1.4 currently has no rules)

- [ ] **GREEN**: Modify `lib/data/wcag_data.dart`
  - Add import at the top alongside existing demo imports:
    `import 'package:wcag_accessibility_demo/demos/use_of_color_demos.dart';`
  - In the Section 1.4 entry (currently lines 110-115), add a `rules:` list:
    - Rule 1.4.1: number `'1.4.1'`, name `'Use of Color'`, level `'A'`, description explaining the rule, `scenarios: useOfColorDemos`
    - Rule 1.4.2: number `'1.4.2'`, name `'Audio Control'`, level `'A'`, description explaining it is not applicable (no audio playback in a Flutter widget demo app), no `scenarios:` parameter (defaults to empty list)

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: `"feat: wire Section 1.4 rules with Use of Color demos and Audio Control placeholder"`

---

## Edge Cases (LOW risk -- minimal)

- [ ] **RED**: Test -- `test('rule 1.4.2 Audio Control description explains not applicable')`
  - Location: `test/data/wcag_data_test.dart` -- add inside the existing group
  - Access `wcagPrinciples[0].sections[3].rules[1]`
  - Assert the description contains `'not'` or `'cannot'` (case-insensitive) to confirm it is a not-applicable explanation, not an accidental empty or generic string
  - This mirrors the same assertion pattern used in the existing Section 1.2 placeholder test

- [ ] **GREEN -> REFACTOR**: Should pass without changes if Behavior 2 is done with a meaningful description. If it fails, update the description text in `wcag_data.dart` to include the word 'not' or 'cannot'.

- [ ] **COMMIT**: `"test: confirm Audio Control placeholder description explains not applicable"`

---

## Final Check

- [ ] **Run full test suite**: `flutter test` -- all tests pass (existing 61 + 4 new tests = 65 total)
- [ ] **Review test names**: Read them top to bottom -- do they describe the feature clearly?
- [ ] **Review implementation**: No dead code, no unused imports, demo content matches spec descriptions for all 3 scenarios

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| Demo scenarios (1 file x 3 tests) | 3 | |
| Data wiring (1 test) | 1 | |
| Edge cases (1 test) | 1 | |
| **Total** | **5** | |

[X] Reviewed
