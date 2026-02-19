# TDD Plan: WCAG Level A Phase 2a -- Slice 1 (Section 2.1 Keyboard Accessible)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: `docs/specs/wcag-level-a-phase-2a-operable-keyboard-timing.md`
- **Slice**: Slice 1 -- Section 2.1 Keyboard Accessible
- **Risk**: LOW
- **Acceptance Criteria**:
  1. `lib/demos/keyboard_demos.dart` exports `keyboardDemos` with exactly 3 scenarios (custom widget not focusable, custom slider without keyboard support, dismissing an overlay with tap-only)
  2. `lib/demos/no_keyboard_trap_demos.dart` exports `noKeyboardTrapDemos` with exactly 2 scenarios (dialog that traps focus, custom dropdown that traps focus)
  3. `lib/demos/character_key_shortcuts_demos.dart` exports `characterKeyShortcutsDemos` with exactly 2 scenarios (single character shortcut without modifier, no ability to remap or disable shortcut)
  4. All 7 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
  5. `lib/data/wcag_data.dart` Section 2.1 (`wcagPrinciples[1].sections[0]`) has `rules:` populated with Rule 2.1.1 ("Keyboard", 3 scenarios), Rule 2.1.2 ("No Keyboard Trap", 2 scenarios), Rule 2.1.4 ("Character Key Shortcuts", 2 scenarios)
  6. All three demo test files pass their 3-test suite; data wiring test added to `test/data/wcag_data_test.dart`

## Codebase Analysis

### File Structure
- New files:
  - `lib/demos/keyboard_demos.dart`
  - `lib/demos/no_keyboard_trap_demos.dart`
  - `lib/demos/character_key_shortcuts_demos.dart`
  - `test/demos/keyboard_demos_test.dart`
  - `test/demos/no_keyboard_trap_demos_test.dart`
  - `test/demos/character_key_shortcuts_demos_test.dart`
- Modified files:
  - `lib/data/wcag_data.dart` -- add 3 imports + `rules:` list to Section 2.1 shell
  - `test/data/wcag_data_test.dart` -- add 1 test inside existing `group('WCAG Data Registry', ...)`

### Test Infrastructure
- Framework: flutter_test
- Run command: `flutter test`
- Existing tests: 66 passing
- Pattern: follow `test/demos/non_text_content_demos_test.dart` exactly -- group name, 3 tests, `reason:` on widget builder assertions

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `demos/` depends on: `data/` (for `DemoScenario` model) only
- `data/` depends on: `demos/` (for wiring scenario lists into rules)
- Demo files must NOT import from `screens/` or `widgets/`
- `wcag_data.dart` imports each new demo list and wires it into the Section 2.1 `rules:` entry

---

## Behavior 1: Keyboard demo scenarios are defined

**Given** a new demo file for rule 2.1.1
**When** I import `keyboardDemos`
**Then** it contains exactly 3 scenarios with non-null widget builders and non-empty strings

- [x] **RED**: Write failing test
  - Location: `test/demos/keyboard_demos_test.dart`
  - Import: `package:wcag_accessibility_demo/demos/keyboard_demos.dart`
  - Three tests inside `group('Keyboard Demos', ...)`:
    1. `test('defines exactly 3 demo scenarios')` -- assert `keyboardDemos.length == 3`
    2. `test('all scenarios have non-null widget builders')` -- loop, assert `badWidget` and `goodWidget` are `isNotNull` with `reason: '${scenario.title} badWidget/goodWidget should not be null'`
    3. `test('all scenarios have non-empty code and explanation')` -- loop, assert `badCode.isNotEmpty`, `goodCode.isNotEmpty`, `explanation.isNotEmpty` are `isTrue`
  - Follow the exact structure of `test/demos/non_text_content_demos_test.dart`

- [x] **RUN**: Confirm all 3 tests FAIL (file does not exist yet)

- [x] **GREEN**: Create `lib/demos/keyboard_demos.dart`
  - Import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
  - Export `final List<DemoScenario> keyboardDemos` with 3 scenarios:

  **Scenario 1 -- "Custom widget not focusable"**
  - `badWidget`: a `GestureDetector` wrapping a `Container` styled with `BoxDecoration` (border radius, color, padding) and a `Text('Submit')` child. It has an `onTap` callback but is not a semantic button -- no `Focus` widget, no `Semantics` wrapper
  - `goodWidget`: an `ElevatedButton(onPressed: () {}, child: Text('Submit'))` which is keyboard-focusable by default
  - `badCode`: code snippet showing the `GestureDetector` + `Container` approach
  - `goodCode`: code snippet showing `ElevatedButton`
  - `explanation`: explains that `GestureDetector` wrapping a styled `Container` is not reachable via keyboard or assistive technology Tab navigation, whereas `ElevatedButton` participates in focus traversal automatically

  **Scenario 2 -- "Custom slider without keyboard support"**
  - `badWidget`: a `GestureDetector` wrapping a `CustomPaint` widget with a fixed height (e.g., 40px), using a `StatefulWidget` approach inline or a simple static `CustomPaint` -- the key point is it has no keyboard increment/decrement. Use a `StatefulWidget` returned from the closure: the widget tracks a `double _value` and a `GestureDetector` with `onPanUpdate` only
  - `goodWidget`: a `StatefulWidget` closure returning a `Column` with a `Slider(value: _value, onChanged: (v) => setState(() => _value = v))` and a `Text` showing the current value -- the built-in `Slider` handles arrow key input automatically
  - `badCode`: snippet showing `GestureDetector` + `CustomPaint`
  - `goodCode`: snippet showing `Slider`
  - `explanation`: explains that `GestureDetector` + `CustomPaint` only responds to pointer/drag gestures; Flutter's `Slider` widget receives focus and responds to arrow keys and page keys out of the box

  **Scenario 3 -- "Dismissing an overlay with tap-only"**
  - `badWidget`: a `StatefulWidget` closure showing a `Stack` with a full-screen dark overlay (`GestureDetector` with `onTap` to close it) and centered content. The only way to dismiss is tapping outside the content area -- no close button, no keyboard handler
  - `goodWidget`: a `StatefulWidget` closure showing a similar stack overlay, but with a `CloseButton` inside the content panel (autofocused via `FocusScope`) and wrapped in a `Shortcuts` + `Actions` pair that maps `LogicalKeyboardKey.escape` to a dismiss action
  - `badCode`: snippet showing the tap-only `Stack` overlay pattern
  - `goodCode`: snippet showing the `CloseButton` + `Shortcuts`/`Actions` dismiss pattern
  - `explanation`: explains that an overlay dismissible only by tapping outside is inaccessible to keyboard users; adding an explicit `CloseButton` in the focus order and an Escape key shortcut via `Shortcuts`/`Actions` provides keyboard-accessible dismissal

- [x] **RUN**: Confirm all 3 tests PASS

- [x] **REFACTOR**: None needed -- straightforward data file

- [x] **COMMIT**: "feat: add Keyboard demo scenarios for rule 2.1.1"

---

## Behavior 2: No Keyboard Trap demo scenarios are defined

**Given** a new demo file for rule 2.1.2
**When** I import `noKeyboardTrapDemos`
**Then** it contains exactly 2 scenarios with non-null widget builders and non-empty strings

- [x] **RED**: Write failing test
  - Location: `test/demos/no_keyboard_trap_demos_test.dart`
  - Import: `package:wcag_accessibility_demo/demos/no_keyboard_trap_demos.dart`
  - Same 3-test pattern inside `group('No Keyboard Trap Demos', ...)` but asserting `noKeyboardTrapDemos.length == 2`

- [x] **RUN**: Confirm all 3 tests FAIL

- [x] **GREEN**: Create `lib/demos/no_keyboard_trap_demos.dart`
  - Import `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
  - Export `final List<DemoScenario> noKeyboardTrapDemos` with 2 scenarios:

  **Scenario 1 -- "Dialog that traps focus"**
  - `badWidget`: a `StatefulWidget` closure with a button that, when pressed, pushes a custom `Stack`/`Positioned` overlay onto the widget tree (not using `showDialog`). The overlay has focusable children inside but no keyboard exit path -- `FocusTrap` or manual `FocusScope` locks focus in with no Escape handler
  - `goodWidget`: a `StatefulWidget` closure with a button that calls `showDialog(context: context, builder: (_) => AlertDialog(...))`. Flutter's `showDialog` handles Escape-to-dismiss and routes focus correctly
  - `badCode`: snippet showing the `Stack`/`Positioned` custom overlay approach with no keyboard exit
  - `goodCode`: snippet showing `showDialog` + `AlertDialog`
  - `explanation`: explains that a manually constructed overlay can trap keyboard focus with no exit; `showDialog` wraps the dialog in a `FocusTrap` that still allows Escape-to-dismiss and properly restores focus to the trigger when closed

  **Scenario 2 -- "Custom dropdown that traps focus"**
  - `badWidget`: a `StatefulWidget` closure showing an `ElevatedButton` that, when pressed, reveals a `Column` of focusable `ListTile` options directly inline (not a proper dropdown). Tab cycles through options but there is no Escape handler to close the panel and return focus to the trigger button
  - `goodWidget`: a `StatefulWidget` closure showing the same trigger button and inline option panel, but wrapped in a `Shortcuts` + `Actions` block mapping `LogicalKeyboardKey.escape` to a close action that calls `setState` to hide the panel and then `FocusScope.of(context).requestFocus(_triggerFocusNode)` to return focus
  - `badCode`: snippet showing the Tab-cycling inline panel with no Escape handler
  - `goodCode`: snippet showing the same panel with `Shortcuts`/`Actions` Escape-to-close and focus restoration
  - `explanation`: explains that a focus trap occurs when Tab cycles through a widget set with no keyboard exit; providing an Escape shortcut that dismisses the panel and restores focus to the trigger satisfies 2.1.2

- [x] **RUN**: Confirm all 3 tests PASS

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: "feat: add No Keyboard Trap demo scenarios for rule 2.1.2"

---

## Behavior 3: Character Key Shortcuts demo scenarios are defined

**Given** a new demo file for rule 2.1.4
**When** I import `characterKeyShortcutsDemos`
**Then** it contains exactly 2 scenarios with non-null widget builders and non-empty strings

- [x] **RED**: Write failing test
  - Location: `test/demos/character_key_shortcuts_demos_test.dart`
  - Import: `package:wcag_accessibility_demo/demos/character_key_shortcuts_demos.dart`
  - Same 3-test pattern inside `group('Character Key Shortcuts Demos', ...)` but asserting `characterKeyShortcutsDemos.length == 2`

- [x] **RUN**: Confirm all 3 tests FAIL

- [x] **GREEN**: Create `lib/demos/character_key_shortcuts_demos.dart`
  - Import `package:flutter/material.dart`, `package:flutter/services.dart`, and `package:wcag_accessibility_demo/data/models.dart`
  - Export `final List<DemoScenario> characterKeyShortcutsDemos` with 2 scenarios:

  **Scenario 1 -- "Single character shortcut without modifier"**
  - `badWidget`: a `StatefulWidget` closure showing a `Shortcuts` + `Actions` block where `SingleActivator(LogicalKeyboardKey.keyS)` (no modifier) is mapped to a save action. A `Text` label shows the current save status. Pressing bare `S` triggers the action even when focus is not on a control, which conflicts with text input fields
  - `goodWidget`: a `StatefulWidget` closure showing the same pattern but the activator is `SingleActivator(LogicalKeyboardKey.keyS, control: true)` (Ctrl+S), which requires a modifier and does not conflict with text input
  - `badCode`: snippet showing `SingleActivator(LogicalKeyboardKey.keyS)` with no modifier keys
  - `goodCode`: snippet showing `SingleActivator(LogicalKeyboardKey.keyS, control: true)`
  - `explanation`: explains that single-character shortcuts (no modifier) conflict with typing in text fields for users who rely on keyboard input or speech-to-text; WCAG 2.1.4 requires that character key shortcuts either use a modifier key (Ctrl, Alt, Shift) or can be turned off/remapped

  **Scenario 2 -- "No ability to remap or disable shortcut"**
  - `badWidget`: a `StatefulWidget` closure where a `Shortcuts` + `Actions` block with `SingleActivator(LogicalKeyboardKey.keyS, control: true)` is always active with no toggle -- a `Text` label reflects save status, but there is no settings control to disable the shortcut
  - `goodWidget`: a `StatefulWidget` closure showing the same shortcut but gated behind a `bool _shortcutsEnabled` flag. A `SwitchListTile` labeled "Enable Ctrl+S shortcut" controls the flag. The `Shortcuts` widget is only included in the tree (or mapped to the action) when `_shortcutsEnabled` is true, making it possible to disable the shortcut
  - `badCode`: snippet showing a hardcoded `Shortcuts` block with no disable mechanism
  - `goodCode`: snippet showing the `_shortcutsEnabled` toggle gating the shortcut
  - `explanation`: explains that users with speech input or custom keyboard layouts need the ability to turn off or remap single-key shortcuts; wrapping the shortcut in a user-controlled toggle satisfies the remappability/disablability requirement of WCAG 2.1.4

- [x] **RUN**: Confirm all 3 tests PASS

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: "feat: add Character Key Shortcuts demo scenarios for rule 2.1.4"

---

## Behavior 4: Section 2.1 has rules 2.1.1, 2.1.2, and 2.1.4 wired in wcag_data

**Given** the wcag data registry
**When** I access Section 2.1 (`wcagPrinciples[1].sections[0]`)
**Then** it contains 3 rules with correct numbers, names, levels, and scenario counts

- [x] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart`
  - Add inside the existing `group('WCAG Data Registry', ...)` block (after the last existing test)
  - Test name: `test('Section 2.1 Keyboard Accessible has rules 2.1.1, 2.1.2, and 2.1.4 with demos')`
  - Access `wcagPrinciples[1].sections[0]`
  - Assert `section.number == '2.1'`
  - Assert `section.rules.length == 3`
  - Assert `section.rules[0].number == '2.1.1'`
  - Assert `section.rules[0].name == 'Keyboard'`
  - Assert `section.rules[0].level == 'A'`
  - Assert `section.rules[0].scenarios.length == 3`
  - Assert `section.rules[1].number == '2.1.2'`
  - Assert `section.rules[1].name == 'No Keyboard Trap'`
  - Assert `section.rules[1].level == 'A'`
  - Assert `section.rules[1].scenarios.length == 2`
  - Assert `section.rules[2].number == '2.1.4'`
  - Assert `section.rules[2].name == 'Character Key Shortcuts'`
  - Assert `section.rules[2].level == 'A'`
  - Assert `section.rules[2].scenarios.length == 2`

- [x] **RUN**: Confirm test FAILS (Section 2.1 shell currently has no `rules:` key)

- [x] **GREEN**: Modify `lib/data/wcag_data.dart`
  - Add 3 import statements at the top (after existing imports):
    - `import 'package:wcag_accessibility_demo/demos/keyboard_demos.dart';`
    - `import 'package:wcag_accessibility_demo/demos/no_keyboard_trap_demos.dart';`
    - `import 'package:wcag_accessibility_demo/demos/character_key_shortcuts_demos.dart';`
  - Locate the Section 2.1 shell (`id: 's2_1'`) and add a `rules:` parameter with 3 `Rule` objects:
    - Rule 2.1.1: `id: 'r2_1_1'`, `number: '2.1.1'`, `name: 'Keyboard'`, `level: 'A'`, appropriate description, `scenarios: keyboardDemos`
    - Rule 2.1.2: `id: 'r2_1_2'`, `number: '2.1.2'`, `name: 'No Keyboard Trap'`, `level: 'A'`, appropriate description, `scenarios: noKeyboardTrapDemos`
    - Rule 2.1.4: `id: 'r2_1_4'`, `number: '2.1.4'`, `name: 'Character Key Shortcuts'`, `level: 'A'`, appropriate description, `scenarios: characterKeyShortcutsDemos`

- [x] **RUN**: Confirm test PASSES

- [x] **REFACTOR**: None needed

- [x] **COMMIT**: "feat: wire Section 2.1 rules with demo scenarios in wcag_data"

---

## Edge Cases (LOW risk -- minimal)

- [x] **RED**: Test -- `test('Section 2.1 total scenario count across all rules is 7')`
  - Location: `test/data/wcag_data_test.dart` -- add inside the existing `group('WCAG Data Registry', ...)`
  - Access `wcagPrinciples[1].sections[0].rules`
  - Sum `rules.fold(0, (sum, r) => sum + r.scenarios.length)`
  - Assert total equals `7`
  - This catches any accidental scenario added or dropped across the three files

- [x] **GREEN -> REFACTOR**: Should pass without changes if Behavior 4 is done correctly. No code change expected.

- [x] **COMMIT**: "test: edge case for Section 2.1 total scenario count"

---

## Final Check

- [x] **Run full test suite**: `flutter test` -- all tests pass (existing 66 + 11 new = 77 passing)
- [x] **Review test names**: Read them top to bottom -- do they describe the keyboard accessibility behaviors clearly?
- [x] **Review implementation**: No unused imports, no dead code, demo widget content matches the scenario descriptions in the spec

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| Keyboard demos (3 tests) | 3 | |
| No Keyboard Trap demos (3 tests) | 3 | |
| Character Key Shortcuts demos (3 tests) | 3 | |
| Data wiring -- Section 2.1 rules (1 test) | 1 | |
| Edge case -- total scenario count (1 test) | 1 | |
| **Total new** | **11** | |
| **Grand total** | **77** | |

[X] Reviewed
