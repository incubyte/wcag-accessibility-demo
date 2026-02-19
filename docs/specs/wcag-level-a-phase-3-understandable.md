# Spec: WCAG Level A Phase 3 — Understandable (Principle 3)

## Overview

Add 7 WCAG 2.2 Level A rules across Sections 3.1 (Readable), 3.2 (Predictable), and 3.3 (Input Assistance) with 16 demo scenarios total. This covers language declaration, predictable focus and input behaviour, consistent help placement, form error identification, field labelling, and redundant-entry elimination. All rules are wired into the existing Section 3.1, 3.2, and 3.3 shells already present in `wcag_data.dart` as empty shells with no `rules:` key.

---

## Slice 1: Section 3.1 (3.1.1) and Section 3.2 (3.2.1, 3.2.2, 3.2.6)

Add rule 3.1.1 with 1 scenario to Section 3.1, and rules 3.2.1, 3.2.2, and 3.2.6 with 2 scenarios each to Section 3.2. Total: 7 demo scenarios across 4 new files.

### Mobile context note for 3.1.1

There is no HTML `lang` attribute in Flutter. The equivalent is `MaterialApp(locale: ...)` to declare the app's primary language so screen readers select the correct pronunciation engine. The bad scenario shows a `MaterialApp` widget tree fragment with no `locale` parameter; the good scenario shows the same fragment with `locale: const Locale('en')` set. One scenario is sufficient for this rule.

### Mobile context note for 3.2.1

On mobile, "change of context" means triggering navigation or opening a dialog purely because a widget received focus. The violation is attaching navigation or dialog logic to `FocusNode.addListener` (or `onFocusChange`) for the focus-gain event. The fix is: receive focus without side effects; act only on explicit user activation (tap or Enter).

### Mobile context note for 3.2.2

Automatically navigating or submitting a form when a `TextField`'s value changes (`onChanged`) is the mobile violation. The fix is to require an explicit button tap to trigger any context change.

### Mobile context note for 3.2.6

This rule (new in WCAG 2.2) requires that help mechanisms appearing across multiple screens appear in the same relative location on every screen. In Flutter, this means a help `IconButton` in the same `AppBar` position on every screen. The demo shows two screens in a single scenario — one correct (consistent trailing `AppBar` help icon) and one incorrect (help icon missing from a screen or placed in the body). A `StatefulWidget`-based demo simulating switching between two simulated screens is the appropriate approach.

### Acceptance Criteria

**3.1.1 Language of Page:**

- [ ] `lib/demos/language_of_page_demos.dart` exists and exports `final List<DemoScenario> languageOfPageDemos` with exactly 1 scenario
- [ ] Language-of-page scenario 1 ("No locale set on MaterialApp") has a bad widget that renders a widget subtree inside a `MaterialApp` (or uses a `Builder` to show the resulting tree) with no `locale` parameter, and a good widget that renders the same subtree inside a `MaterialApp` with `locale: const Locale('en')` explicitly set
- [ ] The scenario has a non-null `badWidget` and `goodWidget` closure, non-empty `badCode`, `goodCode`, and `explanation` strings
- [ ] The `explanation` string mentions that screen readers use the app locale to select the correct pronunciation engine

**3.2.1 On Focus:**

- [ ] `lib/demos/on_focus_demos.dart` exists and exports `final List<DemoScenario> onFocusDemos` with exactly 2 scenarios
- [ ] On-focus scenario 1 ("Navigation triggered on focus") has a bad widget where a `Focus` widget's `onFocusChange` callback calls navigation logic (simulated by updating a visible status label to "Navigated!" without an explicit tap) when `hasFocus` is true, and a good widget where the same `Focus` widget's `onFocusChange` does nothing — the status label only changes on an explicit button tap or `onKey` Enter activation — both widgets are `StatefulWidget`-based
- [ ] On-focus scenario 2 ("Dropdown expands on focus") has a bad widget using a `StatefulWidget` where gaining focus on a trigger widget immediately expands a visible options list (via `FocusNode.addListener` calling `setState`), and a good widget where the same trigger shows an "Options hidden" state when focused and only expands the list when the user explicitly taps or presses Enter
- [ ] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings

**3.2.2 On Input:**

- [ ] `lib/demos/on_input_demos.dart` exists and exports `final List<DemoScenario> onInputDemos` with exactly 2 scenarios
- [ ] On-input scenario 1 ("Form auto-submits when a field reaches expected length") has a bad widget with a `TextField` whose `onChanged` callback checks the input length and, when the threshold is met, updates a visible status label to "Submitted!" without any explicit user action, and a good widget where the `TextField`'s `onChanged` only updates local state and a separate "Submit" `ElevatedButton` is required to trigger the status change — both widgets are `StatefulWidget`-based
- [ ] On-input scenario 2 ("Selection change triggers navigation") has a bad widget with a group of `ChoiceChip` or `Radio`-equivalent widgets where selecting an option immediately updates a visible status label to "Navigated to [option]!" simulating a navigation side-effect, and a good widget where selecting an option only highlights the selection and a "Continue" `ElevatedButton` is required to advance — both widgets are `StatefulWidget`-based
- [ ] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings

**3.2.6 Consistent Help:**

- [ ] `lib/demos/consistent_help_demos.dart` exists and exports `final List<DemoScenario> consistentHelpDemos` with exactly 2 scenarios
- [ ] Consistent-help scenario 1 ("Help icon missing from one screen") has a bad widget that renders two simulated screen panels (tabs or toggled views within the demo widget) where Screen A has an `AppBar` with a help `IconButton` in `actions` and Screen B has an `AppBar` with no help icon at all, and a good widget where both Screen A and Screen B panels each have a help `IconButton` in the same `AppBar` `actions` position — both widgets are `StatefulWidget`-based
- [ ] Consistent-help scenario 2 ("Help appears in different locations across screens") has a bad widget that renders two simulated screen panels where Screen A has a help `IconButton` in the `AppBar` `actions` and Screen B has a help `TextButton` placed in the body content area (not the `AppBar`), and a good widget where both panels show the help mechanism as an `AppBar` `actions` `IconButton` consistently — both widgets are `StatefulWidget`-based
- [ ] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [ ] The `explanation` strings for both consistent-help scenarios reference that WCAG 3.2.6 was added in WCAG 2.2

**Cross-cutting for Slice 1:**

- [ ] All 7 scenarios across the four files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [ ] Every demo file imports only `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
- [ ] `lib/data/wcag_data.dart` Section 3.1 (`id: 's3_1'`) has a `rules:` list containing exactly Rule 3.1.1 with `id: 'r3_1_1'`, `number: '3.1.1'`, `name: 'Language of Page'`, `level: 'A'`, and `scenarios: languageOfPageDemos`
- [ ] `lib/data/wcag_data.dart` Section 3.2 (`id: 's3_2'`) has a `rules:` list containing Rule 3.2.1, Rule 3.2.2, and Rule 3.2.6 with scenario lists `onFocusDemos`, `onInputDemos`, and `consistentHelpDemos` respectively; Rule IDs are `r3_2_1`, `r3_2_2`, `r3_2_6`
- [ ] `lib/data/wcag_data.dart` imports `language_of_page_demos.dart`, `on_focus_demos.dart`, `on_input_demos.dart`, and `consistent_help_demos.dart`
- [ ] `test/demos/language_of_page_demos_test.dart` passes: count is 1, widget builders non-null, all strings non-empty
- [ ] `test/demos/on_focus_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [ ] `test/demos/on_input_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [ ] `test/demos/consistent_help_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [ ] `test/data/wcag_data_test.dart` has a test verifying Section 3.1 (`number: '3.1'`, `name: 'Readable'`) has exactly 1 rule with `number: '3.1.1'`, `name: 'Language of Page'`, `level: 'A'`, and `scenarios.length == 1`
- [ ] `test/data/wcag_data_test.dart` has a test verifying Section 3.2 (`number: '3.2'`, `name: 'Predictable'`) has exactly 3 rules with numbers `3.2.1`, `3.2.2`, `3.2.6` and scenario counts 2, 2, 2 respectively
- [ ] `test/data/wcag_data_test.dart` has a test verifying Section 3.2 total scenario count across all 3 rules is 6
- [ ] Navigating to Section 3.1 in the running app shows rule 3.1.1 with 1 scenario; navigating to Section 3.2 shows 3 rules each with 2 scenarios

---

## Slice 2: Section 3.3 — Rules 3.3.1 (Error Identification) and 3.3.2 (Labels or Instructions)

Add rules 3.3.1 and 3.3.2 with 3 and 2 scenarios respectively to Section 3.3. Total: 5 demo scenarios across 2 new files. Section 3.3 data wiring is completed in Slice 3 once rule 3.3.7 is also ready.

### Acceptance Criteria

**3.3.1 Error Identification:**

- [ ] `lib/demos/error_identification_demos.dart` exists and exports `final List<DemoScenario> errorIdentificationDemos` with exactly 3 scenarios
- [ ] Error-identification scenario 1 ("Error shown by color only") has a bad widget with a `TextField` that on validation failure shows only a red `OutlineInputBorder` with no `errorText` in the `InputDecoration`, and a good widget where the same `TextField` has `InputDecoration(errorText: 'Please enter a valid email address')` when invalid — both widgets are `StatefulWidget`-based with a "Validate" button to trigger validation
- [ ] Error-identification scenario 2 ("Error not announced as a live region") has a bad widget where a validation error string appears as a plain `Text` widget outside the `TextField`'s `InputDecoration` and is not wrapped in a `Semantics` live region (so screen readers do not announce it automatically), and a good widget where the same error text is wrapped in `Semantics(liveRegion: true, child: Text('Error: Email is invalid'))` — both widgets are `StatefulWidget`-based with a "Validate" button
- [ ] Error-identification scenario 3 ("Vague error message") has a bad widget that shows `Text('Error')` when validation fails with no indication of which field or what is wrong, and a good widget that shows `Text('Email field: Please enter a valid email address (e.g., name@example.com)')` identifying both the field and the nature of the problem — both widgets are `StatefulWidget`-based with a "Validate" button
- [ ] All 3 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings

**3.3.2 Labels or Instructions:**

- [ ] `lib/demos/labels_or_instructions_demos.dart` exists and exports `final List<DemoScenario> labelsOrInstructionsDemos` with exactly 2 scenarios
- [ ] Labels-or-instructions scenario 1 ("TextField with hint text but no persistent label") has a bad widget with `TextField(decoration: InputDecoration(hintText: 'e.g., name@example.com'))` where the hint disappears once the user starts typing and there is no `labelText`, and a good widget with `TextField(decoration: InputDecoration(labelText: 'Email address', hintText: 'e.g., name@example.com'))` where the label floats above the field and persists during input — both widgets are `StatefulWidget`-based so the hint-disappearance behavior is observable in the bad widget
- [ ] Labels-or-instructions scenario 2 ("Required field with no indication") has a bad widget with a `TextField(decoration: InputDecoration(labelText: 'Phone number'))` with no required-field marker or helper text, and a good widget with `TextField(decoration: InputDecoration(labelText: 'Phone number *', helperText: 'Required. Include country code.'))` making the requirement visible before submission — both are simple stateless widgets demonstrating the decoration difference
- [ ] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings

**Cross-cutting for Slice 2:**

- [ ] All 5 scenarios across the two files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [ ] Every demo file imports only `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart`
- [ ] `test/demos/error_identification_demos_test.dart` passes: count is 3, all widgets non-null, all strings non-empty
- [ ] `test/demos/labels_or_instructions_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [ ] Section 3.3 data wiring in `wcag_data.dart` is NOT yet required in this slice — wiring is deferred to Slice 3 when all three 3.3 rules are ready

---

## Slice 3: Section 3.3 — Rule 3.3.7 (Redundant Entry) and Full Section 3.3 Data Wiring

Add rule 3.3.7 with 2 scenarios, then wire all three Section 3.3 rules (`errorIdentificationDemos`, `labelsOrInstructionsDemos`, `redundantEntryDemos`) into `wcag_data.dart` as the `rules:` list for Section 3.3.

### Mobile context note for 3.3.7

A multi-step form is the canonical demonstration. The bad scenario shows a two-step form where data entered in step 1 must be retyped in step 2. The good scenario shows the same two-step form where step 2 auto-populates from step 1 state (held in the `StatefulWidget`). Both widgets are `StatefulWidget`-based with visible step navigation (Next / Back buttons or equivalent).

### Acceptance Criteria

**3.3.7 Redundant Entry:**

- [ ] `lib/demos/redundant_entry_demos.dart` exists and exports `final List<DemoScenario> redundantEntryDemos` with exactly 2 scenarios
- [ ] Redundant-entry scenario 1 ("Re-entering email across form steps") has a bad widget showing a two-step form where step 1 has an email `TextField` and a "Next" button, step 2 shows a second empty email `TextField` labeled "Confirm email" that the user must type into again, and a good widget where step 2 instead shows the email entered in step 1 pre-filled in the field (read from widget state) with the option to edit — both widgets are `StatefulWidget`-based with step navigation
- [ ] Redundant-entry scenario 2 ("Billing address duplicates shipping address") has a bad widget showing a two-panel form with separate "Shipping address" and "Billing address" `TextField` groups both requiring manual input, and a good widget that adds a "Same as shipping address" `CheckboxListTile` above the billing fields — when checked it copies the shipping address values into the billing fields from widget state — both widgets are `StatefulWidget`-based
- [ ] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings

**Section 3.3 data wiring:**

- [ ] `lib/demos/redundant_entry_demos.dart` is imported in `lib/data/wcag_data.dart`
- [ ] `lib/demos/error_identification_demos.dart` is imported in `lib/data/wcag_data.dart`
- [ ] `lib/demos/labels_or_instructions_demos.dart` is imported in `lib/data/wcag_data.dart`
- [ ] `lib/data/wcag_data.dart` Section 3.3 (`id: 's3_3'`) has a `rules:` list containing Rule 3.3.1, Rule 3.3.2, and Rule 3.3.7 with `id` values `r3_3_1`, `r3_3_2`, `r3_3_7`, `level: 'A'` for all three, and scenario lists `errorIdentificationDemos`, `labelsOrInstructionsDemos`, `redundantEntryDemos` respectively
- [ ] Rule 3.3.1 has `name: 'Error Identification'` and `number: '3.3.1'`
- [ ] Rule 3.3.2 has `name: 'Labels or Instructions'` and `number: '3.3.2'`
- [ ] Rule 3.3.7 has `name: 'Redundant Entry'` and `number: '3.3.7'`

**Tests for Slice 3:**

- [ ] `test/demos/redundant_entry_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [ ] `test/data/wcag_data_test.dart` has a test verifying Section 3.3 (`number: '3.3'`, `name: 'Input Assistance'`) has exactly 3 rules with numbers `3.3.1`, `3.3.2`, `3.3.7` and scenario counts 3, 2, 2 respectively
- [ ] `test/data/wcag_data_test.dart` has a test verifying Section 3.3 total scenario count across all 3 rules is 7
- [ ] Navigating to Section 3.3 in the running app shows all 3 rules; tapping Error Identification shows 3 scenarios, Labels or Instructions shows 2 scenarios, Redundant Entry shows 2 scenarios

---

## Test Count Projection

| Slice | New demo files | Demo file tests (+3 each) | New data wiring tests | Total new tests |
|-------|----------------|--------------------------|----------------------|-----------------|
| 1     | 4              | 12                       | 3 (s3.1, s3.2 rules, s3.2 total) | 15 |
| 2     | 2              | 6                        | 0 (deferred to slice 3) | 6 |
| 3     | 1              | 3                        | 2 (s3.3 rules, s3.3 total) | 5 |
| **Phase 3 total** | **7** | **21** | **5** | **26** |

Expected test count after Phase 3: **143** (117 baseline + 26 new).

---

## API Shape

File and export naming follows the established convention:

```
lib/demos/language_of_page_demos.dart   → languageOfPageDemos   (List<DemoScenario>, length 1)
lib/demos/on_focus_demos.dart           → onFocusDemos          (List<DemoScenario>, length 2)
lib/demos/on_input_demos.dart           → onInputDemos          (List<DemoScenario>, length 2)
lib/demos/consistent_help_demos.dart    → consistentHelpDemos   (List<DemoScenario>, length 2)
lib/demos/error_identification_demos.dart    → errorIdentificationDemos   (List<DemoScenario>, length 3)
lib/demos/labels_or_instructions_demos.dart → labelsOrInstructionsDemos  (List<DemoScenario>, length 2)
lib/demos/redundant_entry_demos.dart    → redundantEntryDemos   (List<DemoScenario>, length 2)
```

Section 3.3 Rule IDs and structure added to `wcag_data.dart`:

```
Section id: 's3_1' → rules: [ Rule(id: 'r3_1_1', number: '3.1.1', ...) ]
Section id: 's3_2' → rules: [ Rule(id: 'r3_2_1'), Rule(id: 'r3_2_2'), Rule(id: 'r3_2_6') ]
Section id: 's3_3' → rules: [ Rule(id: 'r3_3_1'), Rule(id: 'r3_3_2'), Rule(id: 'r3_3_7') ]
```

---

## Out of Scope

- Rules 4.x (Robust) — separate phase
- WCAG Level AA or AAA criteria (e.g., 3.1.2 Language of Parts, 3.2.3 Consistent Navigation, 3.2.4 Consistent Identification, 3.3.3 Error Suggestion, 3.3.4 Error Prevention)
- Real form routing or multi-screen navigation — redundant-entry and consistent-help demos use simulated multi-step/multi-screen patterns within a single `StatefulWidget`
- Third-party packages — all demos use only `flutter/material.dart` and `wcag_accessibility_demo/data/models.dart`
- Changes to existing screens, navigation structure, theming, or any existing demo files
- Automated accessibility testing, TalkBack/VoiceOver CI integration, or screenshot testing

---

## Technical Context

- **Patterns to follow:** Each rule gets `lib/demos/{rule_name}_demos.dart` exporting `final List<DemoScenario> {ruleName}Demos`. Private `StatefulWidget` subclasses are defined above the exported list within the single file. Follow the structure of `lib/demos/motion_actuation_demos.dart` as the reference for stateful multi-scenario demo files.
- **Imports allowed in demo files:** `package:flutter/material.dart` and `package:wcag_accessibility_demo/data/models.dart` only. No imports from `screens/`, `widgets/`, other demo files, or any third-party package.
- **Stateful demos:** `DemoScenario.badWidget` and `goodWidget` are `WidgetBuilder` (`Widget Function(BuildContext)`) closures. Return a private `StatefulWidget` from the closure for any scenario that needs internal state (form fields, step navigation, focus nodes, validation state). This is the established pattern.
- **Data wiring:** The three Section 3.x `Section(...)` constructors in `lib/data/wcag_data.dart` currently have no `rules:` parameter — they are empty shells. Add `rules: [...]` to each and add the required `import` statements at the top of the file. Wiring for sections 3.1 and 3.2 happens in Slice 1; wiring for section 3.3 happens in Slice 3 after all three 3.3 demo files exist.
- **Rule IDs:** Use the pattern established in existing data — `id: 'r3_1_1'`, `id: 'r3_2_1'`, `id: 'r3_2_2'`, `id: 'r3_2_6'`, `id: 'r3_3_1'`, `id: 'r3_3_2'`, `id: 'r3_3_7'`. All rules have `level: 'A'`.
- **Test pattern:** Each demo file gets `test/demos/{rule_name}_demos_test.dart` with exactly one `group()` containing 3 tests: scenario count, all widgets non-null (with `reason:` per scenario title), all strings non-empty (title, badCode, goodCode, explanation). Data wiring tests are added to the existing `test/data/wcag_data_test.dart`.
- **Key dependencies:** `lib/data/models.dart` (DemoScenario, Rule, Section), `lib/data/wcag_data.dart` (wiring target), `test/data/wcag_data_test.dart` (data test file to extend)
- **Risk level:** LOW

---

[x] Reviewed
