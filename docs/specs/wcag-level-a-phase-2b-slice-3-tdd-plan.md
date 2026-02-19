# TDD Plan: WCAG Level A Phase 2b — Slice 3

## Execution Instructions

Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark WARNING and move to the next independent step.

---

## Context

- **Source**: `docs/specs/wcag-level-a-phase-2b-navigation-input.md`
- **Slice**: Slice 3 — Section 2.5, Rules 2.5.1 (Pointer Gestures), 2.5.2 (Pointer Cancellation), 2.5.3 (Label in Name), 2.5.4 (Motion Actuation)
- **Acceptance Criteria** (from spec):
  - `lib/demos/pointer_gestures_demos.dart` exports `pointerGesturesDemos` with exactly 2 scenarios
  - Scenario 1: `GestureDetector(onScaleUpdate: ...)` only (bad) vs same + "+" and "-" `IconButton` controls (good) — both `StatefulWidget`
  - Scenario 2: `Dismissible` only (bad) vs `Dismissible` + delete `IconButton` in each row (good) — both `StatefulWidget`
  - `lib/demos/pointer_cancellation_demos.dart` exports `pointerCancellationDemos` with exactly 2 scenarios
  - Scenario 1: `Listener(onPointerDown: ...)` fires immediately (bad) vs `GestureDetector(onTap: ...)` fires on pointer up (good) — inline closures
  - Scenario 2: `ElevatedButton` commits immediately (bad) vs shows `SnackBar` with "Undo" action (good) — good widget is `StatefulWidget`
  - `lib/demos/label_in_name_demos.dart` exports `labelInNameDemos` with exactly 2 scenarios
  - Scenario 1: `Semantics(label: 'Find items in catalog')` wrapping `ElevatedButton(child: Text('Search'))` (bad) vs `Semantics(label: 'Search')` (good) — inline closures
  - Scenario 2: search `Icon` with `Tooltip(message: 'Go')` (bad) vs `Tooltip(message: 'Search')` (good) — inline closures
  - `lib/demos/motion_actuation_demos.dart` exports `motionActuationDemos` with exactly 2 scenarios
  - Scenario 1: "Simulate Shake" button as only undo trigger (bad) vs "Simulate Shake" + visible "Undo" `ElevatedButton` (good) — both `StatefulWidget`; explanation notes simulated shake
  - Scenario 2: "Simulate Tilt" drives scrolling with no off switch (bad) vs adds `Switch` labelled "Enable tilt scrolling" (good) — both `StatefulWidget`; explanation notes simulated tilt
  - All 8 scenarios have non-null widget builders, non-empty `badCode`, `goodCode`, `explanation`
  - `wcag_data.dart` Section 2.5 shell gains a `rules:` list with all 4 rules
  - `test/data/wcag_data_test.dart` gets a test verifying Section 2.5 has exactly 4 rules (2.5.1–2.5.4) with counts 2, 2, 2, 2
  - `test/data/wcag_data_test.dart` gets a test verifying Section 2.5 total scenario count is 8

---

## Codebase Analysis

### File Structure

- **New implementation files**:
  - `lib/demos/pointer_gestures_demos.dart`
  - `lib/demos/pointer_cancellation_demos.dart`
  - `lib/demos/label_in_name_demos.dart`
  - `lib/demos/motion_actuation_demos.dart`
- **Modified implementation file**:
  - `lib/data/wcag_data.dart` — add 4 imports and populate the Section s2_5 `rules:` list
- **New test files**:
  - `test/demos/pointer_gestures_demos_test.dart`
  - `test/demos/pointer_cancellation_demos_test.dart`
  - `test/demos/label_in_name_demos_test.dart`
  - `test/demos/motion_actuation_demos_test.dart`
- **Modified test file**:
  - `test/data/wcag_data_test.dart` — add 2 new tests inside the existing `group('WCAG Data Registry', ...)`

### Test Infrastructure

- Framework: `flutter_test` (package:flutter_test/flutter_test.dart)
- Run command: `flutter test`
- Pattern: one `group()` per demo file, exactly 3 `test()` calls inside each group
- Test 1: `'defines exactly N demo scenarios'` — checks `.length`
- Test 2: `'all scenarios have non-null widget builders'` — for-loop with `reason: '${scenario.title} badWidget/goodWidget should not be null'` per scenario
- Test 3: `'all scenarios have non-empty code and explanation'` — checks `title`, `badCode`, `goodCode`, `explanation` all non-empty
- Existing helpers: none (plain `flutter_test` assertions only)

### Existing Code to Be Aware Of

- Section s2_5 in `lib/data/wcag_data.dart` is currently an empty shell with no `rules:` parameter — the `Section` constructor defaults `rules` to `const []`
- There are no existing Section 2.5 tests in `test/data/wcag_data_test.dart` to update or replace — the two new tests are purely additive
- Module boundary: demo files may only import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
- `StatefulWidget` subclasses follow the private-class-above-the-list pattern from `keyboard_demos.dart`: private classes declared above `final List<DemoScenario> ...`, returned from closures as `const _ClassName()`
- `GestureDetector`, `Listener`, `Dismissible`, `Semantics`, `Tooltip`, `SnackBar`, `Switch`, `IconButton`, `ElevatedButton` are all in `package:flutter/material.dart` — no additional imports needed
- Rule 2.5.4 uses **simulated** motion input (a button instead of an accelerometer); the `explanation` string for each 2.5.4 scenario must note that real implementations would use a sensor plugin and describe what the demo is simulating
- Current test count before this slice: **103**
- Expected new tests: **14** (3 + 3 + 3 + 3 for demo files + 2 data wiring tests)
- Expected final count: **117**

---

## Behavior 1: pointer_gestures_demos.dart exists and defines exactly 2 scenarios

**Given** the file `lib/demos/pointer_gestures_demos.dart` does not yet exist
**When** a test imports `pointerGesturesDemos`
**Then** the list has length 2 and all scenarios have non-null builders and non-empty strings

- [ ] **RED**: Write failing test
  - Location: `test/demos/pointer_gestures_demos_test.dart`
  - Create new file with the standard structure: one `group('Pointer Gestures Demos', ...)` containing exactly 3 tests
  - Test 1 name: `'defines exactly 2 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/pointer_gestures_demos.dart`
  - The for-loop in test 2 checks both `badWidget` and `goodWidget` per scenario, each with a `reason:` that includes `scenario.title`
  - The for-loop in test 3 checks `title`, `badCode`, `goodCode`, `explanation` are all `isNotEmpty`

- [ ] **RUN**: `flutter test test/demos/pointer_gestures_demos_test.dart` — confirm it fails with a compilation error (target file does not exist)

- [ ] **GREEN**: Create `lib/demos/pointer_gestures_demos.dart`
  - File imports: `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only
  - Declare four private `StatefulWidget` subclasses above the list (two bad, two good — one pair per scenario)

  Private class pairs to declare:
  - `_BadPinchZoom` / `_BadPinchZoomState` and `_GoodPinchZoom` / `_GoodPinchZoomState`
  - `_BadSwipeDelete` / `_BadSwipeDeleteState` and `_GoodSwipeDelete` / `_GoodSwipeDeleteState`

  Scenario 1 — "Pinch-to-zoom with no single-pointer alternative":
  - Bad widget (`_BadPinchZoom`): state holds a `double _scale` (start at 1.0); `GestureDetector(onScaleUpdate: (details) => setState(() => _scale = details.scale))` wrapping a `Transform.scale` around a placeholder `Container`. No other controls.
  - Good widget (`_GoodPinchZoom`): same `GestureDetector` + `Transform.scale`, but also shows "+" and "-" `IconButton` widgets (e.g., in a `Row` below the zoomed area) that call `setState(() => _scale = (_scale + 0.1).clamp(0.5, 3.0))` and the equivalent subtraction
  - `badCode` snippet: shows `GestureDetector(onScaleUpdate: ...)` wrapping `Transform.scale` with a comment that no single-pointer alternative exists
  - `goodCode` snippet: shows same `GestureDetector` structure plus the two `IconButton` widgets
  - `explanation`: WCAG 2.5.1 requires that functionality using multi-point gestures (like pinch-to-zoom) also be operable with a single pointer. Adding explicit zoom buttons ensures users who cannot perform multi-touch gestures can still zoom.

  Scenario 2 — "Swipe-to-delete with no alternative":
  - Bad widget (`_BadSwipeDelete`): state holds `List<String> _items` (e.g., `['Item A', 'Item B', 'Item C']`); `ListView` of `Dismissible` widgets — swipe is the only deletion path; each row renders only the item text
  - Good widget (`_GoodSwipeDelete`): same `Dismissible` list but each row also includes a delete `IconButton` (`Icons.delete`) that calls `setState(() => _items.remove(item))`, giving a single-pointer alternative to the swipe gesture
  - `badCode` snippet: `Dismissible(key: Key(item), onDismissed: ..., child: ListTile(title: Text(item)))` with no other delete control
  - `goodCode` snippet: same `Dismissible` wrapping a `ListTile` with a `trailing: IconButton(icon: Icon(Icons.delete), onPressed: ...)`
  - `explanation`: WCAG 2.5.1 requires a single-pointer path for multi-point or path-based gestures. A swipe-to-delete `Dismissible` requires a directional drag gesture. Adding a delete `IconButton` means any user can delete an item with a single tap.

  Export: `final List<DemoScenario> pointerGesturesDemos = [...]`

- [ ] **RUN**: `flutter test test/demos/pointer_gestures_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Confirm `_scale` clamping in scenario 1's good widget prevents values going out of a sensible range. Verify that the `_items` list in scenario 2 is defined with `final` or initialized in state (not as a top-level const). No structural changes expected if tests are green.

- [ ] **COMMIT**: `feat: add pointer_gestures_demos with 2 scenarios (rule 2.5.1)`

---

## Behavior 2: pointer_cancellation_demos.dart exists and defines exactly 2 scenarios

**Given** the file `lib/demos/pointer_cancellation_demos.dart` does not yet exist
**When** a test imports `pointerCancellationDemos`
**Then** the list has length 2 and all scenarios have non-null builders and non-empty strings

- [ ] **RED**: Write failing test
  - Location: `test/demos/pointer_cancellation_demos_test.dart`
  - Create new file with the standard structure: one `group('Pointer Cancellation Demos', ...)` containing exactly 3 tests
  - Test 1 name: `'defines exactly 2 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/pointer_cancellation_demos.dart`
  - Same for-loop and `reason:` pattern as Behavior 1's test file

- [ ] **RUN**: `flutter test test/demos/pointer_cancellation_demos_test.dart` — confirm compilation error

- [ ] **GREEN**: Create `lib/demos/pointer_cancellation_demos.dart`
  - File imports: `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only
  - Scenario 1 uses inline closures for both bad and good widgets
  - Scenario 2: bad widget uses an inline closure; good widget uses a private `StatefulWidget` (needs `ScaffoldMessenger` to show the `SnackBar`)

  Private class pair to declare (for scenario 2 good widget only):
  - `_GoodUndoAction` / `_GoodUndoActionState`

  Scenario 1 — "Action fires on pointer down":
  - Bad widget (inline closure): `Listener(onPointerDown: (_) { /* irreversible action fires immediately */ }, child: Container(..., child: Text('Delete account')))` — the action triggers the moment the user's finger touches the screen; the user cannot cancel by sliding away
  - Good widget (inline closure): `GestureDetector(onTap: () { /* action fires on pointer up */ }, child: ElevatedButton(onPressed: null, child: Text('Delete account')))` — alternatively, simply `ElevatedButton(onPressed: () {}, child: Text('Delete account'))`. The key is that `onTap` / `onPressed` fires on pointer up (tap completion), allowing the user to cancel by sliding their finger away before lifting
  - `badCode` snippet: `Listener(onPointerDown: (_) => performAction(), child: ...)`
  - `goodCode` snippet: `GestureDetector(onTap: () => performAction(), child: ...)`
  - `explanation`: WCAG 2.5.2 requires that the down-event of a pointer not be used to execute the part of the function that is not reversible. Using `onPointerDown` fires an action the moment the user touches the screen, before they can change their mind. Using `onTap` (which fires on pointer up) allows a user to cancel by sliding their finger off the target before releasing.

  Scenario 2 — "No undo for an irreversible action":
  - Bad widget (inline closure): `ElevatedButton(onPressed: () {}, child: const Text('Send'))` — pressing commits the action immediately with no recovery path shown
  - Good widget (`_GoodUndoAction` StatefulWidget): state renders an `ElevatedButton(onPressed: _sendWithUndo, child: const Text('Send'))`. The `_sendWithUndo` method calls `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Message sent'), action: SnackBarAction(label: 'Undo', onPressed: _undoSend)))`. The state tracks a `bool _sent` to optionally show a "Sent" indicator.
  - `badCode` snippet: `ElevatedButton(onPressed: () => commitImmediately(), child: Text('Send'))`
  - `goodCode` snippet: shows `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Message sent'), action: SnackBarAction(label: 'Undo', onPressed: undo)))` called from the button's `onPressed`
  - `explanation`: WCAG 2.5.2 requires that irreversible actions be abortable or reversible. A "Send" button with no confirmation or undo gives users no recovery path after an accidental tap. Showing a `SnackBar` with an "Undo" action provides a time-limited window to reverse the action before it is finalised.

  Export: `final List<DemoScenario> pointerCancellationDemos = [...]`

- [ ] **RUN**: `flutter test test/demos/pointer_cancellation_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Verify `_GoodUndoActionState` correctly accesses `ScaffoldMessenger` (it needs a `Scaffold` ancestor; the `DemoScenarioBlock` host widget already provides one). If `context` is unavailable at the call site, use a `GlobalKey<ScaffoldMessengerState>` or check that the demo host supplies a `Scaffold`. No test change is needed — the renderer provides the scaffold context.

- [ ] **COMMIT**: `feat: add pointer_cancellation_demos with 2 scenarios (rule 2.5.2)`

---

## Behavior 3: label_in_name_demos.dart exists and defines exactly 2 scenarios

**Given** the file `lib/demos/label_in_name_demos.dart` does not yet exist
**When** a test imports `labelInNameDemos`
**Then** the list has length 2 and all scenarios have non-null builders and non-empty strings

- [ ] **RED**: Write failing test
  - Location: `test/demos/label_in_name_demos_test.dart`
  - Create new file: one `group('Label in Name Demos', ...)` with exactly 3 tests
  - Test 1 name: `'defines exactly 2 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/label_in_name_demos.dart`
  - Same for-loop and `reason:` pattern as previous behavior test files

- [ ] **RUN**: `flutter test test/demos/label_in_name_demos_test.dart` — confirm compilation error

- [ ] **GREEN**: Create `lib/demos/label_in_name_demos.dart`
  - File imports: `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only
  - Both scenarios use inline closures — no `StatefulWidget` needed

  Scenario 1 — "Semantic label does not contain visible text":
  - Bad widget (inline closure): `Semantics(label: 'Find items in catalog', child: ElevatedButton(onPressed: () {}, child: const Text('Search')))`. The accessible name ('Find items in catalog') does not contain or begin with the visible button text ('Search'), so voice control users saying "Search" cannot activate this button.
  - Good widget (inline closure): `Semantics(label: 'Search', child: ElevatedButton(onPressed: () {}, child: const Text('Search')))`. The accessible name matches the visible text exactly.
  - `badCode` snippet: `Semantics(label: 'Find items in catalog', child: ElevatedButton(child: Text('Search')))`
  - `goodCode` snippet: `Semantics(label: 'Search', child: ElevatedButton(child: Text('Search')))`
  - `explanation`: WCAG 2.5.3 requires that the accessible name of a component contain the visible text label. When a `Semantics` node replaces the visible text with a different string, voice control users who say the visible word cannot match it to the accessible name the OS uses to route commands. The accessible label should be identical to or start with the visible text.

  Scenario 2 — "Icon button tooltip mismatches visible intent":
  - Bad widget (inline closure): `Tooltip(message: 'Go', child: IconButton(icon: const Icon(Icons.search), onPressed: () {}))`. The tooltip text ('Go') is what assistive technology announces as the button's accessible name, but it does not reflect the visual meaning of a search icon.
  - Good widget (inline closure): `Tooltip(message: 'Search', child: IconButton(icon: const Icon(Icons.search), onPressed: () {}))`. The tooltip text matches the icon's evident purpose.
  - `badCode` snippet: `Tooltip(message: 'Go', child: IconButton(icon: Icon(Icons.search), onPressed: () {}))`
  - `goodCode` snippet: `Tooltip(message: 'Search', child: IconButton(icon: Icon(Icons.search), onPressed: () {}))`
  - `explanation`: For `IconButton`, Flutter uses the `Tooltip.message` as the accessible name announced by screen readers and used by voice control. When the tooltip text does not reflect the icon's visual purpose, voice control users cannot activate the button by saying what they see. Setting the tooltip to match the icon's meaning satisfies WCAG 2.5.3.

  Export: `final List<DemoScenario> labelInNameDemos = [...]`

- [ ] **RUN**: `flutter test test/demos/label_in_name_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Verify the `explanation` strings are complete and mention voice control users specifically. No structural refactor expected.

- [ ] **COMMIT**: `feat: add label_in_name_demos with 2 scenarios (rule 2.5.3)`

---

## Behavior 4: motion_actuation_demos.dart exists and defines exactly 2 scenarios

**Given** the file `lib/demos/motion_actuation_demos.dart` does not yet exist
**When** a test imports `motionActuationDemos`
**Then** the list has length 2 and all scenarios have non-null builders and non-empty strings

- [ ] **RED**: Write failing test
  - Location: `test/demos/motion_actuation_demos_test.dart`
  - Create new file: one `group('Motion Actuation Demos', ...)` with exactly 3 tests
  - Test 1 name: `'defines exactly 2 demo scenarios'`
  - Test 2 name: `'all scenarios have non-null widget builders'`
  - Test 3 name: `'all scenarios have non-empty code and explanation'`
  - Import: `package:wcag_accessibility_demo/demos/motion_actuation_demos.dart`
  - Same for-loop and `reason:` pattern as previous behavior test files

- [ ] **RUN**: `flutter test test/demos/motion_actuation_demos_test.dart` — confirm compilation error

- [ ] **GREEN**: Create `lib/demos/motion_actuation_demos.dart`
  - File imports: `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only
  - Both scenarios require `StatefulWidget` — declare four private classes above the list

  Private class pairs to declare:
  - `_BadShakeUndo` / `_BadShakeUndoState` and `_GoodShakeUndo` / `_GoodShakeUndoState`
  - `_BadTiltScroll` / `_BadTiltScrollState` and `_GoodTiltScroll` / `_GoodTiltScrollState`

  Scenario 1 — "Shake to undo with no button alternative":
  - Bad widget (`_BadShakeUndo`): state holds a `String _status` (e.g., 'No action yet'). Renders a `Column` with a `Text(_status)` and an `ElevatedButton(onPressed: _simulateShake, child: const Text('Simulate Shake'))`. `_simulateShake` sets `_status` to 'Action undone (shake)'. There is no other control. A user who cannot physically shake the device has no way to trigger undo.
  - Good widget (`_GoodShakeUndo`): same state and "Simulate Shake" button, but also includes an `ElevatedButton(onPressed: _undo, child: const Text('Undo'))` that performs the identical action as the shake. Both buttons call the same `_undo` method.
  - `badCode` snippet: shows only the "Simulate Shake" button with no alternative path
  - `goodCode` snippet: shows both the "Simulate Shake" button and the standalone "Undo" `ElevatedButton`
  - `explanation`: In this demo, "Simulate Shake" represents a real shake gesture that would be detected by an accelerometer sensor (e.g., via the `sensors_plus` plugin). WCAG 2.5.4 requires that functionality triggered by device motion also be operable without motion. Providing an explicit "Undo" button gives users who cannot or prefer not to shake the device an equivalent non-motion path.

  Scenario 2 — "Motion-controlled scroll with no disable option":
  - Bad widget (`_BadTiltScroll`): state holds a `ScrollController _scrollController` and a `bool _tiltEnabled = true`. Renders a `Column` with a "Simulate Tilt" `ElevatedButton` (calls `_scrollController.animateTo(...)` to scroll the list) and a `ListView` of items. There is no way for the user to turn off the motion-controlled scrolling.
  - Good widget (`_GoodTiltScroll`): same `ScrollController` and list, but adds a `Row` with a `Text('Enable tilt scrolling')` label and a `Switch(value: _tiltEnabled, onChanged: (v) => setState(() => _tiltEnabled = v))`. The "Simulate Tilt" button only calls `_scrollController.animateTo(...)` when `_tiltEnabled` is true; otherwise it does nothing. Dispose the `ScrollController` in `dispose()`.
  - `badCode` snippet: shows "Simulate Tilt" button with unconditional `scrollController.animateTo(...)` and no disable control
  - `goodCode` snippet: shows the `Switch` widget and the conditional check `if (_tiltEnabled) scrollController.animateTo(...)`
  - `explanation`: In this demo, "Simulate Tilt" represents a real tilt-to-scroll feature that would read device orientation via a sensor plugin. WCAG 2.5.4 requires that motion-activated functionality can be disabled. Without an off switch, users who activate motion inadvertently (e.g., tremor) or who cannot stabilise the device cannot prevent unwanted scrolling. Adding a `Switch` lets users opt out of motion input entirely.

  Export: `final List<DemoScenario> motionActuationDemos = [...]`

- [ ] **RUN**: `flutter test test/demos/motion_actuation_demos_test.dart` — confirm all 3 tests pass

- [ ] **REFACTOR**: Verify `_scrollController` is disposed in `_GoodTiltScrollState.dispose()`. Verify the `explanation` strings for both scenarios explicitly mention that real implementations require a sensor plugin and name what the button is simulating. No structural changes expected if tests are green.

- [ ] **COMMIT**: `feat: add motion_actuation_demos with 2 scenarios (rule 2.5.4)`

---

## Behavior 5: wcag_data.dart wires all 4 rules into Section 2.5

**Given** Section s2_5 is currently an empty shell (no `rules:` key)
**When** all 4 rules are written into its `rules:` list
**Then** Section 2.5 has 4 rules with counts 2, 2, 2, 2 and both new data tests pass

This behavior uses a "write all RED tests first, then wire one rule at a time GREEN" approach. Write both data tests before touching `wcag_data.dart`.

### Step 5a — RED: Write both data tests

- [ ] **RED**: Add two new tests to `test/data/wcag_data_test.dart` inside the existing `group('WCAG Data Registry', ...)` block (append after the last existing test in the group)

  Test 1 name: `'Section 2.5 Input Modalities has rules 2.5.1, 2.5.2, 2.5.3, and 2.5.4 with demos'`

  Body:
  - Look up Section 2.5 via `wcagPrinciples[1].sections[4]` (Section 2.5 is index 4 within Principle 2's sections)
  - Assert `section.number == '2.5'`
  - Assert `section.rules.length == 4`
  - Assert `section.rules[0].number == '2.5.1'` and `name == 'Pointer Gestures'` and `level == 'A'` and `scenarios.length == 2`
  - Assert `section.rules[1].number == '2.5.2'` and `name == 'Pointer Cancellation'` and `level == 'A'` and `scenarios.length == 2`
  - Assert `section.rules[2].number == '2.5.3'` and `name == 'Label in Name'` and `level == 'A'` and `scenarios.length == 2`
  - Assert `section.rules[3].number == '2.5.4'` and `name == 'Motion Actuation'` and `level == 'A'` and `scenarios.length == 2`

  Test 2 name: `'Section 2.5 total scenario count across all 4 rules is 8'`

  Body:
  - Get rules from `wcagPrinciples[1].sections[4].rules`
  - Fold to sum `r.scenarios.length`
  - Assert total `== 8`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — confirm both new tests FAIL (Section 2.5 currently has 0 rules, so `rules.length` is 0 and total is 0)

### Step 5b — GREEN: Wire rule 2.5.1 (Pointer Gestures)

- [ ] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add import at top: `package:wcag_accessibility_demo/demos/pointer_gestures_demos.dart`
  - Add a `rules: [...]` parameter to the Section s2_5 `Section(...)` constructor (currently it has no `rules:` key — add it)
  - First rule entry:
    - `id: 'r2_5_1'`
    - `number: '2.5.1'`
    - `name: 'Pointer Gestures'`
    - `level: 'A'`
    - `description:` All functionality that uses multipoint or path-based gestures can also be operated with a single pointer without a path-based gesture. In Flutter, any `GestureDetector` using multi-touch callbacks (scale, pan) must have a single-tap or button alternative.
    - `scenarios: pointerGesturesDemos`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — both tests still fail (rules.length is 1, not 4; total is 2, not 8). Expected — continue.

### Step 5c — GREEN: Wire rule 2.5.2 (Pointer Cancellation)

- [ ] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add import: `package:wcag_accessibility_demo/demos/pointer_cancellation_demos.dart`
  - Append second rule to Section s2_5's `rules:` list:
    - `id: 'r2_5_2'`
    - `number: '2.5.2'`
    - `name: 'Pointer Cancellation'`
    - `level: 'A'`
    - `description:` For functionality that can be operated using a single pointer, at least one of the following is true: no down-event, abort or undo, up reversal, or essential. In Flutter, prefer `onTap` (fires on pointer up) over `onPointerDown` for irreversible actions, and provide an undo path for actions that cannot be reversed on up.
    - `scenarios: pointerCancellationDemos`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — both tests still fail (rules.length is 2; total is 4). Expected — continue.

### Step 5d — GREEN: Wire rule 2.5.3 (Label in Name)

- [ ] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add import: `package:wcag_accessibility_demo/demos/label_in_name_demos.dart`
  - Append third rule to Section s2_5's `rules:` list:
    - `id: 'r2_5_3'`
    - `number: '2.5.3'`
    - `name: 'Label in Name'`
    - `level: 'A'`
    - `description:` For user interface components with labels that include text or images of text, the accessible name contains the text that is presented visually. In Flutter, a `Semantics` label that replaces rather than contains the visible text will break voice control — the accessible name must start with or match the visible label.
    - `scenarios: labelInNameDemos`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — both tests still fail (rules.length is 3; total is 6). Expected — continue.

### Step 5e — GREEN: Wire rule 2.5.4 (Motion Actuation)

- [ ] **GREEN**: Edit `lib/data/wcag_data.dart`
  - Add import: `package:wcag_accessibility_demo/demos/motion_actuation_demos.dart`
  - Append fourth rule to Section s2_5's `rules:` list:
    - `id: 'r2_5_4'`
    - `number: '2.5.4'`
    - `name: 'Motion Actuation'`
    - `level: 'A'`
    - `description:` Functionality triggered by device motion or user motion can also be operated by user interface components, and the motion trigger can be disabled. In Flutter, any feature driven by sensor data (accelerometer, gyroscope) must have an equivalent non-motion control and a user setting to disable the motion trigger.
    - `scenarios: motionActuationDemos`

- [ ] **RUN**: `flutter test test/data/wcag_data_test.dart` — confirm both new tests now PASS

- [ ] **RUN**: `flutter test` — confirm all 117 tests pass (103 existing + 3 pointer_gestures + 3 pointer_cancellation + 3 label_in_name + 3 motion_actuation + 2 data wiring tests)

- [ ] **REFACTOR**: Read through the Section s2_5 block in `lib/data/wcag_data.dart`. Verify the four rule entries are consistently indented, all four new imports are present at the top of the file (grouped with the other demo imports), and no trailing commas are missing. No logic changes needed.

- [ ] **COMMIT**: `feat: wire rules 2.5.1–2.5.4 into Section 2.5 (input modalities)`

---

## Edge Cases

Risk level is LOW. The scenarios are declarative data lists with no runtime logic beyond simple `setState` calls in `StatefulWidget` demos. Edge cases focus on structural completeness.

### Always (all risk levels)

- [ ] Verify that the for-loop in each `'all scenarios have non-null widget builders'` test uses `reason: '${scenario.title} badWidget should not be null'` and `reason: '${scenario.title} goodWidget should not be null'` — so a missing closure is identified by scenario title, not just list index. Confirm this is true in all four new test files.

- [ ] Verify that the for-loop in each `'all scenarios have non-empty code and explanation'` test checks all four string fields: `title`, `badCode`, `goodCode`, `explanation`. Confirm all four fields are checked in all four new test files.

- [ ] Verify the `explanation` strings for both motion_actuation scenarios contain a reference to sensor simulation — they must note that the "Simulate Shake" / "Simulate Tilt" button represents a real sensor gesture and that production implementations would use a sensor plugin.

- [ ] **GREEN**: These are structural verifications covered by the tests already written in Behaviors 1–4. If any field is missing or an `explanation` omits the simulation note, fix the demo list entry — not the test.

- [ ] **COMMIT**: no separate commit needed if all fields were correct on first pass; include any fix in the relevant behavior's commit

---

## Final Check

- [ ] **Run full test suite**: `flutter test` — all 117 tests pass
- [ ] **Review test names**: Read all 14 new test names top to bottom — they describe behaviors in plain English, not implementation details
- [ ] **Review import boundaries**: All four new demo files import only `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`. Confirm with a grep or manual check.
- [ ] **Review StatefulWidget dispose**: `_GoodTiltScrollState` must dispose `_scrollController`. The focus-node-holding scenario in prior slices used dispose — apply the same discipline here.
- [ ] **Review wcag_data.dart**: Section s2_5 has exactly 4 rules in order 2.5.1, 2.5.2, 2.5.3, 2.5.4. All four new imports are present and follow the existing import grouping pattern.
- [ ] **Review simulation notes**: Both motion_actuation scenario `explanation` strings mention that the demo simulates a real sensor gesture and describe what a production implementation would require (sensor plugin).

## Test Summary

| Category | # Tests | Status |
|---|---|---|
| pointer_gestures_demos_test.dart | 3 | pending |
| pointer_cancellation_demos_test.dart | 3 | pending |
| label_in_name_demos_test.dart | 3 | pending |
| motion_actuation_demos_test.dart | 3 | pending |
| wcag_data_test.dart (new Section 2.5 tests) | 2 | pending |
| **Total new** | **14** | pending |
| **Running total** | **117** | pending |

---

[x] Reviewed
