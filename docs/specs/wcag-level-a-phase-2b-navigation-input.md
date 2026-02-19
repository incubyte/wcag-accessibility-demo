# Spec: WCAG Level A Phase 2b — Operable: Navigable and Input Modalities

## Overview

Add 8 WCAG 2.2 Level A rules across Sections 2.4 (Navigable) and 2.5 (Input Modalities) with 17 demo scenarios total. This covers navigation aids (bypass blocks, page titles, focus order, link purpose) and input flexibility (pointer gesture alternatives, pointer cancellation, label-in-name matching, motion actuation alternatives). All rules are wired into the existing Section 2.4 and 2.5 shells already present in `wcag_data.dart`.

---

## Slice 1: Section 2.4 — Rules 2.4.1 and 2.4.2 (Bypass Blocks, Page Titled)

Add rules 2.4.1 and 2.4.2 with 4 demo scenarios to Section 2.4.

### Mobile context note for 2.4.1

"Skip navigation links" are a web concept with no direct Flutter equivalent. The mobile analogy is semantic grouping that allows a screen reader user (VoiceOver/TalkBack) to navigate by landmark rather than swiping through every item. Scenarios use `Semantics` with `container: true` and named landmark labels to demonstrate the pattern; no skip-link widget is built.

### Acceptance Criteria

- [x] `lib/demos/bypass_blocks_demos.dart` exists and exports `final List<DemoScenario> bypassBlocksDemos` with exactly 2 scenarios
- [x] Bypass-blocks scenario 1 ("No semantic grouping for repeated navigation") has a bad widget that renders a long navigation list as a plain `Column` of `TextButton` items with no semantic grouping, and a good widget that wraps the same list in a `Semantics` widget with `container: true` and `label: 'Navigation'` so screen readers can treat it as a single navigable landmark
- [x] Bypass-blocks scenario 2 ("Unlabeled content regions") has a bad widget that renders a navigation section and a main content section as adjacent `Column` children with no semantic distinction, and a good widget that wraps each section in a `Semantics` widget with `label: 'Navigation'` and `label: 'Main content'` respectively
- [x] `lib/demos/page_titled_demos.dart` exists and exports `final List<DemoScenario> pageTitledDemos` with exactly 2 scenarios
- [x] Page-titled scenario 1 ("Screen with no semantic route title") has a bad widget that renders a `Scaffold` body with no `AppBar` and no `Semantics` route label, and a good widget that wraps the same `Scaffold` body in `Semantics(namesRoute: true, label: 'Order History')` so the screen has a programmatically determinable title
- [x] Page-titled scenario 2 ("Generic or missing AppBar title") has a bad widget using `AppBar(title: Text('Page'))` and a good widget using `AppBar(title: Text('Order History'))` with a meaningful, descriptive title
- [x] All 4 scenarios across both files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.4 has a `rules:` list that includes Rule 2.4.1 ("Bypass Blocks", `bypassBlocksDemos`) and Rule 2.4.2 ("Page Titled", `pageTitledDemos`) as the first two entries
- [x] `test/demos/bypass_blocks_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/page_titled_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.4 contains Rule 2.4.1 ("Bypass Blocks") with 2 scenarios and Rule 2.4.2 ("Page Titled") with 2 scenarios
- [ ] Navigating to Section 2.4 in the running app shows both rules; tapping each rule opens its detail screen with the correct scenarios

---

## Slice 2: Section 2.4 — Rules 2.4.3 and 2.4.4 (Focus Order, Link Purpose)

Add rules 2.4.3 and 2.4.4 with 5 demo scenarios to Section 2.4.

### Mobile context note for 2.4.3

Physical keyboard Tab traversal is uncommon on mobile. The mobile-relevant concept is assistive-technology swipe order (VoiceOver/TalkBack), which follows the same `FocusTraversalGroup` traversal order Flutter uses. Scenarios demonstrate `FocusTraversalGroup` with `OrderedTraversalPolicy` and `ExcludeFocus` — both verifiable without a physical keyboard and directly meaningful to screen reader users. Scenario 2 (focus recovery after deletion) involves `StatefulWidget` and programmatic `FocusScope` calls; the demo simulates a deletable list and shows focus moving to the next item rather than jumping to the top.

### Acceptance Criteria

- [x] `lib/demos/focus_order_demos.dart` exists and exports `final List<DemoScenario> focusOrderDemos` with exactly 3 scenarios
- [x] Focus-order scenario 1 ("Illogical traversal order in a form") has a bad widget where a two-column form layout is built with `Row` widgets causing traversal to jump left-right-left-right across unrelated fields, and a good widget that wraps the form in a `FocusTraversalGroup` using `OrderedTraversalPolicy` so traversal follows top-to-bottom logical reading order
- [x] Focus-order scenario 2 ("Focus jumps to top after list item deletion") has a bad widget where deleting a list item causes focus to fall back to the top of the list, and a good widget that uses `FocusScope.of(context).requestFocus(...)` after deletion to move focus to the next item (or the previous item if the deleted item was last) — both widgets are `StatefulWidget`-based
- [x] Focus-order scenario 3 ("Background widgets receive focus when modal is shown") has a bad widget that uses a `Stack` where a simulated modal overlay is shown but background widgets beneath it remain in the focus tree and are reachable by traversal, and a good widget that wraps the background content in `ExcludeFocus(excluding: _modalVisible)` so background widgets are excluded from traversal while the modal is open — `StatefulWidget`-based
- [x] `lib/demos/link_purpose_demos.dart` exists and exports `final List<DemoScenario> linkPurposeDemos` with exactly 2 scenarios
- [x] Link-purpose scenario 1 ("Vague link text") has a bad widget using `TextButton(child: Text('Click here'))` and a good widget using `TextButton(child: Text('View order #1234 details'))` where the link text describes its destination
- [x] Link-purpose scenario 2 ("Repeated identical link text in a list") has a bad widget rendering a list where every row has a `TextButton(child: Text('View'))` with no distinguishing context, and a good widget where each row wraps its `TextButton` in `Semantics(label: 'View [item name] details')` making each link's purpose distinct to screen readers while the visible text remains 'View'
- [x] All 5 scenarios across both files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.4 `rules:` list includes Rule 2.4.3 ("Focus Order", `focusOrderDemos`) and Rule 2.4.4 ("Link Purpose (In Context)", `linkPurposeDemos`) after the Slice 1 entries — Section 2.4 now has 4 rules total
- [x] `test/demos/focus_order_demos_test.dart` passes: count is 3, all widgets non-null, all strings non-empty
- [x] `test/demos/link_purpose_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.4 contains exactly 4 rules with numbers 2.4.1, 2.4.2, 2.4.3, 2.4.4 and scenario counts 2, 2, 3, 2 respectively
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.4 total scenario count across all 4 rules is 9
- [ ] Navigating to Section 2.4 shows all 4 rules; tapping Focus Order shows 3 scenarios; tapping Link Purpose shows 2 scenarios

---

## Slice 3: Section 2.5 — Rules 2.5.1, 2.5.2, 2.5.3, 2.5.4 (Input Modalities)

Add rules 2.5.1, 2.5.2, 2.5.3, and 2.5.4 with 8 demo scenarios to Section 2.5.

### Mobile context note for 2.5.4

`accelerometer` / gyroscope sensor APIs require a plugin (`sensors_plus`) that is not in this project and would violate the `flutter/material.dart`-only import constraint. Scenarios for 2.5.4 are **simulated demos**: the "motion input" is represented by a button that triggers the same action a shake or tilt would trigger, and the lesson is taught through the presence or absence of a non-motion alternative and a disable toggle. The `explanation` string for each scenario must note that real implementations would use a sensor plugin and call out exactly what the demo is simulating.

### Acceptance Criteria

**2.5.1 Pointer Gestures:**

- [x] `lib/demos/pointer_gestures_demos.dart` exists and exports `final List<DemoScenario> pointerGesturesDemos` with exactly 2 scenarios
- [x] Pointer-gestures scenario 1 ("Pinch-to-zoom with no single-pointer alternative") has a bad widget using only `GestureDetector(onScaleUpdate: ...)` to control a zoom level with no other control available, and a good widget that keeps the same `GestureDetector` but adds "+" and "-" `IconButton` controls that adjust zoom level, ensuring the feature is reachable without a multi-point gesture — both widgets are `StatefulWidget`-based
- [x] Pointer-gestures scenario 2 ("Swipe-to-delete with no alternative") has a bad widget using `Dismissible` as the only way to delete a list item, and a good widget that combines `Dismissible` with a delete `IconButton` visible in each list row so deletion is reachable without a swipe — both widgets are `StatefulWidget`-based

**2.5.2 Pointer Cancellation:**

- [x] `lib/demos/pointer_cancellation_demos.dart` exists and exports `final List<DemoScenario> pointerCancellationDemos` with exactly 2 scenarios
- [x] Pointer-cancellation scenario 1 ("Action fires on pointer down") has a bad widget using `Listener(onPointerDown: ...)` to trigger an irreversible action immediately on finger touch, and a good widget using `GestureDetector(onTap: ...)` (which fires on pointer up / completion) for the same action, allowing the user to cancel by moving their finger away before lifting
- [x] Pointer-cancellation scenario 2 ("No undo for an irreversible action") has a bad widget with a "Send" `ElevatedButton` that commits the action immediately with no recovery path, and a good widget that shows a `SnackBar` with an "Undo" action after pressing Send, giving the user a window to cancel before the action is finalised — `StatefulWidget`-based

**2.5.3 Label in Name:**

- [x] `lib/demos/label_in_name_demos.dart` exists and exports `final List<DemoScenario> labelInNameDemos` with exactly 2 scenarios
- [x] Label-in-name scenario 1 ("Semantic label does not contain visible text") has a bad widget with an `ElevatedButton(child: Text('Search'))` wrapped in `Semantics(label: 'Find items in catalog')` where the semantic label completely replaces the visible text rather than containing it, and a good widget where the `Semantics(label: 'Search')` label matches or starts with the visible button text 'Search'
- [x] Label-in-name scenario 2 ("Icon button tooltip mismatches visible intent") has a bad widget using a search `Icon` with `Tooltip(message: 'Go')` where the tooltip (the accessible name) does not reflect the visual meaning of the icon, and a good widget using the same search `Icon` with `Tooltip(message: 'Search')` so the accessible name matches what a sighted user would infer

**2.5.4 Motion Actuation (simulated):**

- [x] `lib/demos/motion_actuation_demos.dart` exists and exports `final List<DemoScenario> motionActuationDemos` with exactly 2 scenarios
- [x] Motion-actuation scenario 1 ("Shake to undo with no button alternative") has a bad widget with a "Simulate Shake" button as the only undo trigger (representing a shake gesture with no non-motion path), and a good widget that provides the same "Simulate Shake" trigger plus a visible "Undo" `ElevatedButton` performing the identical action — both `StatefulWidget`-based; the `explanation` notes this simulates a shake gesture using a button and describes what a real implementation would require
- [x] Motion-actuation scenario 2 ("Motion-controlled scroll with no disable option") has a bad widget with a "Simulate Tilt" button that drives a scrolling list and no way to turn it off (representing tilt-to-scroll with no disable option), and a good widget that adds a `Switch` labelled "Enable tilt scrolling" allowing the motion-based scroll to be disabled — `StatefulWidget`-based; the `explanation` notes this simulates tilt input and describes what a real implementation would require

**Cross-cutting for Slice 3:**

- [x] All 8 scenarios across the four files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.5 has a `rules:` list with Rule 2.5.1 ("Pointer Gestures", `pointerGesturesDemos`), Rule 2.5.2 ("Pointer Cancellation", `pointerCancellationDemos`), Rule 2.5.3 ("Label in Name", `labelInNameDemos`), and Rule 2.5.4 ("Motion Actuation", `motionActuationDemos`)
- [x] `test/demos/pointer_gestures_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/pointer_cancellation_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/label_in_name_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/motion_actuation_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.5 has exactly 4 rules with numbers 2.5.1, 2.5.2, 2.5.3, 2.5.4 and scenario counts 2, 2, 2, 2 respectively
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.5 total scenario count is 8
- [ ] Navigating to Section 2.5 in the running app shows all 4 rules; tapping each rule opens its detail screen with the correct scenarios

---

## Test Count Projection

| Slice | New demo files | Demo file tests (+3 each) | Data wiring tests | Total new tests |
|-------|---------------|--------------------------|-------------------|-----------------|
| 1     | 2             | 6                        | 1                 | 7               |
| 2     | 2             | 6                        | 2                 | 8               |
| 3     | 4             | 12                       | 2                 | 14              |
| **Phase 2b total** | **8** | **24** | **5** | **29** |

Expected test count after Phase 2b: **118** (89 baseline + 29 new).

---

## Out of Scope

- Rules 3.x (Understandable) and 4.x (Robust) — separate phases
- WCAG Level AA or AAA criteria
- Real sensor integration (accelerometer, gyroscope) — these require a plugin not in the project; 2.5.4 uses simulated demos only
- Automated accessibility testing, TalkBack/VoiceOver CI integration, or screenshot testing
- Changes to the app's navigation structure, theming, or any existing screens beyond populating the Section 2.4 and 2.5 `rules:` shells
- WCAG 2.4.5 (Multiple Ways), 2.4.6 (Headings and Labels), 2.4.7 (Focus Visible) — these are Level AA; only the four Level A rules in 2.4 are in scope
- Actual audio or video playback in any scenario

---

## Technical Context

- **Patterns to follow:** Each rule gets `lib/demos/{rule_name}_demos.dart` exporting `final List<DemoScenario> {ruleName}Demos`. Follow the structure of `lib/demos/keyboard_demos.dart` — private `StatefulWidget` subclasses defined above the exported list, all within the single file.
- **Imports allowed in demo files:** `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only. No imports from `screens/`, `widgets/`, or any third-party package.
- **`flutter/services.dart`:** The Phase 2a `keyboard_demos.dart` imports this for `LogicalKeyboardKey`. Phase 2b demos that need `FocusScope`, `FocusTraversalGroup`, or `ExcludeFocus` do not require `services.dart` — all are in `flutter/material.dart`.
- **Stateful demos:** `DemoScenario.badWidget` and `goodWidget` are `WidgetBuilder` (`Widget Function(BuildContext)`) closures. Returning a `StatefulWidget` from a closure is the established pattern (see `keyboard_demos.dart` scenarios 2 and 3). All interactive scenarios in this phase require `StatefulWidget`.
- **Data wiring:** Import each new demo list at the top of `lib/data/wcag_data.dart` and add the `rules:` parameter to the Section 2.4 and 2.5 `Section(...)` constructors. Both sections currently have no `rules:` key — they are empty shells.
- **File naming convention:**
  - `lib/demos/bypass_blocks_demos.dart` → `bypassBlocksDemos`
  - `lib/demos/page_titled_demos.dart` → `pageTitledDemos`
  - `lib/demos/focus_order_demos.dart` → `focusOrderDemos`
  - `lib/demos/link_purpose_demos.dart` → `linkPurposeDemos`
  - `lib/demos/pointer_gestures_demos.dart` → `pointerGesturesDemos`
  - `lib/demos/pointer_cancellation_demos.dart` → `pointerCancellationDemos`
  - `lib/demos/label_in_name_demos.dart` → `labelInNameDemos`
  - `lib/demos/motion_actuation_demos.dart` → `motionActuationDemos`
- **Test pattern:** Each demo file gets `test/demos/{rule_name}_demos_test.dart` with exactly one `group()` containing 3 tests: scenario count, all widgets non-null (with `reason:` per scenario), all strings non-empty. Data wiring tests are added to the existing `test/data/wcag_data_test.dart`.
- **Rule IDs for `wcag_data.dart`:** Use the pattern established in existing data — `id: 'r2_4_1'`, `id: 'r2_5_1'`, etc.; `level: 'A'` for all 8 rules.
- **Key dependencies:** `lib/data/models.dart` (DemoScenario, Rule, Section), `lib/data/wcag_data.dart` (wiring target), `test/data/wcag_data_test.dart` (data test file to extend)
- **Risk level:** LOW

---

[x] Reviewed
