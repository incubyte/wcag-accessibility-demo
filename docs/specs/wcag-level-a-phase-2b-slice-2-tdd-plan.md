# TDD Plan: WCAG Level A Phase 2b — Slice 2

## Execution Instructions

Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark WARNING and move to the next independent step.

---

## Context

- **Source**: `docs/specs/wcag-level-a-phase-2b-navigation-input.md`
- **Slice**: Slice 2 — Section 2.4, Rules 2.4.3 (Focus Order) and 2.4.4 (Link Purpose)
- **Acceptance Criteria** (from spec):
  - `lib/demos/focus_order_demos.dart` exports `focusOrderDemos` with exactly 3 scenarios
  - Scenario 1: illogical traversal in a two-column Row form (bad) vs `FocusTraversalGroup` + `OrderedTraversalPolicy` (good)
  - Scenario 2: focus falls to top after list item deletion (bad) vs `FocusScope.of(context).requestFocus(...)` to next/prev item (good) — both `StatefulWidget`
  - Scenario 3: background widgets focusable through a Stack overlay (bad) vs `ExcludeFocus(excluding: _modalVisible)` (good) — both `StatefulWidget`
  - `lib/demos/link_purpose_demos.dart` exports `linkPurposeDemos` with exactly 2 scenarios
  - Scenario 1: `TextButton(child: Text('Click here'))` (bad) vs `TextButton(child: Text('View order #1234 details'))` (good)
  - Scenario 2: every list row has `TextButton(child: Text('View'))` with no context (bad) vs each row wrapped in `Semantics(label: 'View [item] details')` (good)
  - All 5 scenarios have non-null widget builders, non-empty badCode, goodCode, explanation
  - `wcag_data.dart` Section 2.4 rules list gains rules 2.4.3 and 2.4.4 (4 rules total)
  - `test/data/wcag_data_test.dart` verifies Section 2.4 has exactly 4 rules (2.4.1–2.4.4) with counts 2, 2, 3, 2
  - `test/data/wcag_data_test.dart` verifies Section 2.4 total scenario count is 9

---

## Codebase Analysis

### File Structure

- **New implementation files**:
  - `lib/demos/focus_order_demos.dart`
  - `lib/demos/link_purpose_demos.dart`
- **Modified implementation file**:
  - `lib/data/wcag_data.dart` — add imports + rules 2.4.3 and 2.4.4 to Section s2_4
- **New test files**:
  - `test/demos/focus_order_demos_test.dart`
  - `test/demos/link_purpose_demos_test.dart`
- **Modified test file**:
  - `test/data/wcag_data_test.dart` — replace the existing 2.4 wiring test and add total-count test

### Test Infrastructure

- Framework: `flutter_test` (package:flutter_test/flutter_test.dart)
- Run command: `flutter test`
- Pattern: one `group()` per demo file, exactly 3 `test()` calls inside each group
- Test 1: `'defines exactly N demo scenarios'` — checks `.length`
- Test 2: `'all scenarios have non-null widget builders'` — for-loop with `reason:` per scenario
- Test 3: `'all scenarios have non-empty code and explanation'` — checks title, badCode, goodCode, explanation
- Existing helpers: none (plain dart:test assertions only)

### Existing Code to Be Aware Of

- Section s2_4 in `lib/data/wcag_data.dart` currently has `rules: [r2_4_1, r2_4_2]` (added in Slice 1)
- `test/data/wcag_data_test.dart` has an existing test `'Section 2.4 Navigable has rules 2.4.1 and 2.4.2 with demos'` that asserts `rules.length == 2` — this test MUST be replaced or updated; once rules 2.4.3 and 2.4.4 are wired, the length assertion will be 4
- Module boundary: demo files may only import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
- `StatefulWidget` subclasses for interactive scenarios follow the private-class-above-the-list pattern used in `keyboard_demos.dart`
- `FocusTraversalGroup`, `OrderedTraversalPolicy`, `FocusTraversalOrder`, `NumericFocusOrder`, `ExcludeFocus`, `FocusScope` are all in `flutter/material.dart` — no additional imports needed

---

## Behavior 1: focus_order_demos.dart exists and defines exactly 3 scenarios

**Given** the file `lib/demos/focus_order_demos.dart` does not yet exist
**When** a test imports `focusOrderDemos`
**Then** the list has length 3

- [ ] **RED**: Write failing test
  - Location: `test/demos/focus_order_demos_test.dart`
  - Create file with the standard group + 3 tests structure
  - Test 1 name: `'defines exactly 3 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/focus_order_demos.dart`
  - The group name should be `'Focus Order Demos'`

- [ ] **RUN**: `flutter test test/demos/focus_order_demos_test.dart` — confirm it fails with a compilation error (file not found)

- [ ] **GREEN**: Create `lib/demos/focus_order_demos.dart`
  - File header: import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
  - Declare three private `StatefulWidget` pairs (bad/good) for scenarios 2 and 3; scenario 1 can use inline closures
  - Export `final List<DemoScenario> focusOrderDemos` with exactly 3 entries, each having non-null `badWidget`, `goodWidget`, non-empty `badCode`, `goodCode`, `explanation`

  Scenario 1 — "Illogical traversal order in a form":
  - Bad widget (inline closure): two `Row` widgets each containing two `TextField`s — the layout causes focus to hop left-right across unrelated fields. Use plain `Column` of `Row([TextField(...), TextField(...)])` pairs with no traversal policy
  - Good widget (inline closure): same two rows of fields but the outer `Column` is wrapped in `FocusTraversalGroup(policy: OrderedTraversalPolicy(), child: ...)` and each `TextField` is wrapped in `FocusTraversalOrder(order: NumericFocusOrder(N), child: ...)` with ascending N values top-to-bottom
  - `badCode` snippet shows the bare `Row`/`TextField` structure with a comment explaining the bad traversal
  - `goodCode` snippet shows `FocusTraversalGroup` + `OrderedTraversalPolicy` + `FocusTraversalOrder` wrapping
  - `explanation` describes how `FocusTraversalGroup` with `OrderedTraversalPolicy` makes swipe order match logical reading order for screen reader users

  Scenario 2 — "Focus jumps to top after list item deletion":
  - Declare `_BadFocusOnDeleteList` / `_BadFocusOnDeleteListState` and `_GoodFocusOnDeleteList` / `_GoodFocusOnDeleteListState` as private classes above the list
  - Bad state: a `ListView` of 3 items each with a delete `IconButton`; deleting simply calls `setState(() => items.remove(...))` with no explicit focus management — focus snaps back to the top of the list
  - Good state: same list, but after removal the handler calls `FocusScope.of(context).requestFocus(...)` targeting the `FocusNode` of the next item (or previous item if the deleted one was last), stored in a parallel `List<FocusNode>`
  - `badCode` shows `setState` with only `items.remove(...)` and no focus management
  - `goodCode` shows `FocusScope.of(context).requestFocus(nextNode)` called after removal
  - `explanation` explains that when focus is lost after deletion the OS returns focus to the top of the traversal tree, disorienting screen reader users; explicitly requesting focus on the adjacent item keeps the user's position in the list

  Scenario 3 — "Background widgets receive focus when modal is shown":
  - Declare `_BadModalFocusTrap` / `_BadModalFocusTrapState` and `_GoodModalFocusTrap` / `_GoodModalFocusTrapState`
  - Bad state: a `Stack` with a background `Column` of focusable `ElevatedButton`s and a simulated overlay `Container`; when `_modalVisible` is true the background buttons remain in the focus tree and are reachable by traversal
  - Good state: same `Stack` but the background content is wrapped in `ExcludeFocus(excluding: _modalVisible, child: ...)` — while the modal is visible, background widgets are excluded from traversal
  - The overlay in the good version should contain at least one focusable widget (e.g., a `TextButton` to close it) and use `autofocus: true` on a `Focus` ancestor so focus enters the modal immediately
  - `badCode` shows the bare `Stack` with no `ExcludeFocus`
  - `goodCode` shows `ExcludeFocus(excluding: _modalVisible, ...)` around the background
  - `explanation` explains that without `ExcludeFocus` a screen reader user swiping through elements can reach content "behind" a modal overlay, breaking the expected focus containment

- [ ] **RUN**: `flutter test test/demos/focus_order_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Review private class names for clarity; ensure `FocusNode` objects created in `initState` are disposed in `dispose` in scenario 2's good widget. Check that `badCode` / `goodCode` strings are realistic snippets (not full widget trees — just the key structural lines). No structural changes needed if tests are green.

- [ ] **COMMIT**: `feat: add focus_order_demos with 3 scenarios (rule 2.4.3)`

---

## Behavior 2: link_purpose_demos.dart exists and defines exactly 2 scenarios

**Given** the file `lib/demos/link_purpose_demos.dart` does not yet exist
**When** a test imports `linkPurposeDemos`
**Then** the list has length 2

- [ ] **RED**: Write failing test
  - Location: `test/demos/link_purpose_demos_test.dart`
  - Standard group + 3 tests structure
  - Test 1 name: `'defines exactly 2 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/link_purpose_demos.dart`
  - Group name: `'Link Purpose Demos'`

- [ ] **RUN**: `flutter test test/demos/link_purpose_demos_test.dart` — confirm compilation error (file not found)

- [ ] **GREEN**: Create `lib/demos/link_purpose_demos.dart`
  - Imports: `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
  - Both scenarios use inline closures — no `StatefulWidget` needed
  - Export `final List<DemoScenario> linkPurposeDemos` with exactly 2 entries

  Scenario 1 — "Vague link text":
  - Bad widget: `TextButton(onPressed: () {}, child: const Text('Click here'))` — the link text gives no indication of destination
  - Good widget: `TextButton(onPressed: () {}, child: const Text('View order #1234 details'))` — link text describes its destination
  - `badCode` shows `TextButton(child: Text('Click here'))`
  - `goodCode` shows `TextButton(child: Text('View order #1234 details'))`
  - `explanation` explains that ambiguous link text like "Click here" gives screen reader users no information about the destination when navigating by links; descriptive text satisfies 2.4.4

  Scenario 2 — "Repeated identical link text in a list":
  - Bad widget: a `Column` of 3 items each rendered as a `Row` containing item name `Text` and `TextButton(onPressed: () {}, child: const Text('View'))` — every "View" button is semantically identical
  - Good widget: same `Column` of rows but each row's `TextButton` is wrapped in `Semantics(label: 'View [item name] details', child: TextButton(...))` — visible text stays "View" but the accessible name is distinct per row. Use concrete item names such as "Widget A", "Widget B", "Widget C"
  - `badCode` shows the bare `TextButton(child: Text('View'))` inside a `ListView.builder` or `Column`
  - `goodCode` shows `Semantics(label: 'View Widget A details', child: TextButton(child: Text('View')))`
  - `explanation` explains that when multiple interactive elements share identical visible text, screen reader users navigating by element announcements cannot distinguish destinations; `Semantics(label: ...)` provides a unique accessible name without changing the visible UI

- [ ] **RUN**: `flutter test test/demos/link_purpose_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Verify item names in scenario 2 are concrete strings. Ensure `explanation` strings are complete sentences. No structural refactor expected.

- [ ] **COMMIT**: `feat: add link_purpose_demos with 2 scenarios (rule 2.4.4)`

---

## Behavior 3: wcag_data.dart wires rule 2.4.3 (Focus Order) into Section 2.4

**Given** Section s2_4 currently has 2 rules (2.4.1 and 2.4.2)
**When** rule 2.4.3 is appended to its `rules:` list
**Then** Section 2.4 has 3 rules and the test for Section 2.4 content reflects this

Note: The existing test `'Section 2.4 Navigable has rules 2.4.1 and 2.4.2 with demos'` in `test/data/wcag_data_test.dart` asserts `rules.length == 2`. It will break as soon as the wiring is added. That test must be updated (replaced) as part of the GREEN step for Behavior 3. The replacement test covers all 4 rules in one go (see Behavior 4), so update the existing test to be the final 4-rule form during Behavior 3's GREEN step — this is safe because Behavior 4's test is also written before Behavior 3's GREEN runs.

- [ ] **RED**: Write failing tests in `test/data/wcag_data_test.dart`

  Replace the existing test `'Section 2.4 Navigable has rules 2.4.1 and 2.4.2 with demos'` with a new test that asserts all 4 rules. The new test name and content are defined here — write it now, then let it fail until the wiring is complete.

  New test name: `'Section 2.4 Navigable has rules 2.4.1, 2.4.2, 2.4.3, and 2.4.4 with demos'`

  The test body should:
  - Look up section 2.4 via `wcagPrinciples[1].sections[3]`
  - Assert `section.number == '2.4'`
  - Assert `section.rules.length == 4`
  - Assert rule indexes 0–3 have numbers `'2.4.1'`, `'2.4.2'`, `'2.4.3'`, `'2.4.4'`
  - Assert rule indexes 0–3 have names `'Bypass Blocks'`, `'Page Titled'`, `'Focus Order'`, `'Link Purpose (In Context)'`
  - Assert all 4 rules have `level == 'A'`
  - Assert scenario counts: 2, 2, 3, 2

  Also add a second new test (this is Behavior 4's test written now so both fail together):

  Test name: `'Section 2.4 total scenario count across all 4 rules is 9'`

  Body:
  - Get rules from `wcagPrinciples[1].sections[3].rules`
  - Fold to sum `r.scenarios.length`
  - Assert total `== 9`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — confirm both new tests FAIL (the replaced test fails because `rules.length` is still 2; the total-count test fails because sum is still 4)

- [ ] **GREEN**: Wire rule 2.4.3 into `lib/data/wcag_data.dart`

  Add import at the top of `wcag_data.dart`:
  ```
  import 'package:wcag_accessibility_demo/demos/focus_order_demos.dart';
  ```

  Add Rule entry to Section s2_4's `rules:` list after the rule 2.4.2 entry:
  - `id: 'r2_4_3'`
  - `number: '2.4.3'`
  - `name: 'Focus Order'`
  - `level: 'A'`
  - `description:` a plain-English description of the rule: focus order must match reading order; on mobile this means swipe traversal order follows visual/logical layout, achievable with `FocusTraversalGroup` and `OrderedTraversalPolicy`
  - `scenarios: focusOrderDemos`

  After this step, `rules.length` for s2_4 is 3 and total scenario count is 7.

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — the 4-rule test still fails (length is 3, not 4). The total-count test fails (7, not 9). That is expected — rule 2.4.4 is wired in Behavior 4.

- [ ] **REFACTOR**: None needed at this step.

---

## Behavior 4: wcag_data.dart wires rule 2.4.4 (Link Purpose) into Section 2.4

**Given** Section s2_4 now has 3 rules
**When** rule 2.4.4 is appended to its `rules:` list
**Then** Section 2.4 has 4 rules, total scenario count is 9, and both data tests pass

- [ ] **RED**: Both target tests were already written in Behavior 3's RED step and are still failing. Confirm they are failing before proceeding.

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — confirm the two tests still fail

- [ ] **GREEN**: Wire rule 2.4.4 into `lib/data/wcag_data.dart`

  Add import:
  ```
  import 'package:wcag_accessibility_demo/demos/link_purpose_demos.dart';
  ```

  Add Rule entry to Section s2_4's `rules:` list after rule 2.4.3:
  - `id: 'r2_4_4'`
  - `number: '2.4.4'`
  - `name: 'Link Purpose (In Context)'`
  - `level: 'A'`
  - `description:` the purpose of each link or interactive control can be determined from the link text alone or from the link text together with its programmatically determined context; in Flutter use descriptive button labels or `Semantics(label: ...)` to provide context that isn't visible
  - `scenarios: linkPurposeDemos`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — confirm both target tests now PASS

- [ ] **RUN**: `flutter test` — confirm all 104 tests pass (96 existing + 3 focus_order + 3 link_purpose + 2 new data tests)

- [ ] **REFACTOR**: Read through `lib/data/wcag_data.dart` Section s2_4 block. Verify the 4 rule entries are consistently formatted (same indent style, no trailing commas missing). No logic changes needed.

- [ ] **COMMIT**: `feat: wire rules 2.4.3 and 2.4.4 into Section 2.4 (focus order, link purpose)`

---

## Edge Cases

Risk level is LOW. The scenarios are declarative data lists with no runtime logic. Edge cases are limited to list-structure integrity.

### Always (all risk levels)

- [ ] **RED**: Verify test `'all scenarios have non-null widget builders'` in `focus_order_demos_test.dart` loops over all 3 scenarios and uses `reason: '${scenario.title} badWidget should not be null'` so a missing closure is identified by scenario title, not just an index
  - This is covered by the standard test template — confirm the loop uses `reason:` with the scenario title (not a generic message)

- [ ] **RED**: Verify test `'all scenarios have non-empty code and explanation'` checks all four string fields: `title`, `badCode`, `goodCode`, `explanation` (not just one or two)
  - Confirm this covers all four fields in both `focus_order_demos_test.dart` and `link_purpose_demos_test.dart`

- [ ] **GREEN**: These are structural tests already written in Behavior 1 and Behavior 2. If any field is missing, fix the demo list entry — not the test.

- [ ] **COMMIT**: `test: confirm edge-case coverage in focus_order and link_purpose demo tests` (only if any fix was needed; otherwise no separate commit)

---

## Final Check

- [ ] **Run full test suite**: `flutter test` — all 104 tests pass
- [ ] **Review test names**: Read the 8 new test names top to bottom — they should read as plain English descriptions of behavior, not implementation details
- [ ] **Review implementation files**: Check `focus_order_demos.dart` — do all 3 `FocusNode` objects in scenario 2's good widget get disposed in `dispose()`? Does `ExcludeFocus` in scenario 3 use the correct `bool` state variable?
- [ ] **Review wcag_data.dart**: Section s2_4 has exactly 4 rules in the correct order (2.4.1, 2.4.2, 2.4.3, 2.4.4). Both new imports are present at the top.
- [ ] **Confirm no import boundary violations**: `focus_order_demos.dart` and `link_purpose_demos.dart` import only `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`

## Test Summary

| Category | # Tests | Status |
|---|---|---|
| focus_order_demos_test.dart | 3 | pending |
| link_purpose_demos_test.dart | 3 | pending |
| wcag_data_test.dart (new) | 2 | pending |
| **Total new** | **8** | pending |
| **Running total** | **104** | pending |

---

[x] Reviewed
