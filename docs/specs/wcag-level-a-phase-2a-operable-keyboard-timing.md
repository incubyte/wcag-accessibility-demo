# Spec: WCAG Level A Phase 2a — Operable: Keyboard, Timing, and Seizures

## Overview

Add 6 WCAG 2.2 Level A rules across Sections 2.1, 2.2, and 2.3 with 13 demo scenarios total. This covers keyboard accessibility (focus, traps, shortcuts), time control (adjustable limits, pause/stop), and seizure safety (flash rate limits, reduced-motion respect). All rules are wired into the existing Operable principle shells already present in `wcag_data.dart`.

---

## [x] Slice 1: Section 2.1 — Keyboard Accessible

Add rules 2.1.1, 2.1.2, and 2.1.4 with 7 demo scenarios to Section 2.1.

### Acceptance Criteria

- [x] `lib/demos/keyboard_demos.dart` exists and exports `final List<DemoScenario> keyboardDemos` with exactly 3 scenarios
- [x] Keyboard scenario 1 ("Custom widget not focusable") has a bad widget using `GestureDetector` wrapping a `Container` styled as a button, and a good widget using `InkWell` or `ElevatedButton` that is keyboard-focusable by default
- [x] Keyboard scenario 2 ("Custom slider without keyboard support") has a bad widget using `GestureDetector` + `CustomPaint` that only responds to drag, and a good widget using Flutter's built-in `Slider`
- [x] Keyboard scenario 3 ("Dismissing an overlay with tap-only") has a bad widget that can only be dismissed by tapping outside, and a good widget with an explicit close button that receives focus plus Escape key handling via `Shortcuts`/`Actions`
- [x] `lib/demos/no_keyboard_trap_demos.dart` exists and exports `final List<DemoScenario> noKeyboardTrapDemos` with exactly 2 scenarios
- [x] No-keyboard-trap scenario 1 ("Dialog that traps focus") has a bad widget built with `Stack`/`Positioned` that captures focus with no keyboard exit, and a good widget using `showDialog` which provides built-in Escape-to-dismiss
- [x] No-keyboard-trap scenario 2 ("Custom dropdown that traps focus") has a bad widget where Tab cycles through options endlessly, and a good widget that handles Escape to close and return focus to the trigger
- [x] `lib/demos/character_key_shortcuts_demos.dart` exists and exports `final List<DemoScenario> characterKeyShortcutsDemos` with exactly 2 scenarios
- [x] Character-key-shortcuts scenario 1 ("Single character shortcut without modifier") has a bad widget using a bare single-key `Shortcuts` binding (e.g., bare `S` key) that would conflict with text input, and a good widget requiring a modifier key (e.g., `Ctrl+S`)
- [x] Character-key-shortcuts scenario 2 ("No ability to remap or disable shortcut") has a bad widget with a hardcoded shortcut and no off-switch, and a good widget with a settings toggle that disables the shortcut when turned off
- [x] All 7 scenarios across the three files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.1 has `rules:` populated with Rule 2.1.1 ("Keyboard", `keyboardDemos`), Rule 2.1.2 ("No Keyboard Trap", `noKeyboardTrapDemos`), and Rule 2.1.4 ("Character Key Shortcuts", `characterKeyShortcutsDemos`)
- [x] `test/demos/keyboard_demos_test.dart` passes: count is 3, all widgets non-null, all strings non-empty
- [x] `test/demos/no_keyboard_trap_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/character_key_shortcuts_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.1 has 3 rules with numbers 2.1.1, 2.1.2, 2.1.4 and the correct scenario counts (3, 2, 2)
- [x] Navigating to Section 2.1 in the running app shows all three rules; tapping each rule opens its detail screen with the correct scenarios

---

## Slice 2: Section 2.2 — Enough Time

Add rules 2.2.1 and 2.2.2 with 4 demo scenarios to Section 2.2.

**Design rationale:** WCAG 2.2.1 targets time limits *imposed on the user* — session timeouts, OTP expiry, timed forms. Carousels and decorative animations are not time limits in this sense; users are not forced to act before a deadline. WCAG 2.2.2 targets *auto-playing audio and video* — media that starts without user intent and competes with the user's attention or screen reader. Decorative looping animations (loading spinners, page transitions) are expected app behaviour and are explicitly out of scope for 2.2.2.

### Acceptance Criteria

- [x] `lib/demos/timing_adjustable_demos.dart` exists and exports `final List<DemoScenario> timingAdjustableDemos` with exactly 2 scenarios
- [x] Timing-adjustable scenario 1 ("Auto-logout with no warning") bad widget uses a `Timer` that counts down and displays "Session timed out" after 30 seconds with no warning shown; good widget uses a `Timer` that shows a warning at 20 seconds with an "Extend time" button that resets the countdown — both `StatefulWidget`-based
- [x] Timing-adjustable scenario 2 ("OTP code with no warning or resend") bad widget shows a 6-digit code with a 30-second countdown that expires silently; good widget shows the same code with a warning at 10 seconds, a "Resend code" button that resets the timer, and the countdown turns red when expiry is near — both `StatefulWidget`-based
- [x] `lib/demos/pause_stop_hide_demos.dart` exists and exports `final List<DemoScenario> pauseStopHideDemos` with exactly 2 scenarios
- [x] Pause-stop-hide scenario 1 ("Auto-playing audio with no controls") bad widget renders a realistic audio player UI that begins playing immediately on load (simulated — no real audio) with no visible pause or stop control; good widget renders the same player UI starting in a paused state with a clearly labelled play/pause `IconButton` that has a `Semantics` label — both `StatelessWidget`/`StatefulWidget`-based
- [x] Pause-stop-hide scenario 2 ("Auto-playing video with no controls") bad widget renders a video player shell (black container + playing indicator) that begins playing on load with no controls; good widget renders the same shell starting paused, with a prominent play/pause `IconButton` overlaid on the video area and a `Semantics` label — `StatefulWidget`-based
- [x] All 4 scenarios across the two files have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.2 has `rules:` populated with Rule 2.2.1 ("Timing Adjustable", `timingAdjustableDemos`) and Rule 2.2.2 ("Pause, Stop, Hide", `pauseStopHideDemos`)
- [x] `test/demos/timing_adjustable_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/demos/pause_stop_hide_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.2 has 2 rules with numbers 2.2.1 and 2.2.2 and the correct scenario counts (2, 2)
- [ ] Navigating to Section 2.2 in the running app shows both rules; tapping each rule opens its detail screen

---

## [x] Slice 3: Section 2.3 — Seizures and Physical Reactions

Add rule 2.3.1 with 2 demo scenarios to Section 2.3. The good widgets read `MediaQuery.of(context).disableAnimations`; the `BuildContext` available in the closure makes this possible without any model changes.

### Acceptance Criteria

- [x] `lib/demos/three_flashes_demos.dart` exists and exports `final List<DemoScenario> threeFlashesDemos` with exactly 2 scenarios
- [x] Three-flashes scenario 1 ("Rapidly flashing widget") bad widget uses an `AnimationController` toggling visibility at more than 3 times per second; good widget limits the flash rate to below 3 flashes per second — both widgets are `StatefulWidget`-based
- [x] Three-flashes scenario 2 ("Ignoring reduced motion preference") bad widget flashes an alert indicator without checking `MediaQuery.of(context).disableAnimations`; good widget checks `MediaQuery.of(context).disableAnimations` and shows a static icon plus text label instead of flashing when the preference is enabled — the good widget's closure receives `BuildContext` and uses it to call `MediaQuery.of(context)`
- [x] All 2 scenarios have non-null `badWidget` and `goodWidget` closures, non-empty `badCode`, `goodCode`, and `explanation` strings
- [x] `lib/data/wcag_data.dart` Section 2.3 has `rules:` populated with Rule 2.3.1 ("Three Flashes or Below Threshold", `threeFlashesDemos`)
- [x] `test/demos/three_flashes_demos_test.dart` passes: count is 2, all widgets non-null, all strings non-empty
- [x] `test/data/wcag_data_test.dart` has a test verifying Section 2.3 has 1 rule with number 2.3.1 and 2 scenarios
- [ ] Navigating to Section 2.3 in the running app shows rule 2.3.1; tapping it opens the detail screen with both scenarios

---

## Out of Scope

- Rules 2.4.x and 2.5.x — those belong to Phase 2b
- Principle 3 (Understandable) and Principle 4 (Robust) rules — separate phases
- Level AA or AAA criteria
- Automated accessibility testing, TalkBack/VoiceOver integration, or CI pipeline changes
- Changes to the app's navigation structure, theming, or existing screens beyond adding data to the Section 2.1, 2.2, 2.3 shells
- Placeholder/skipped rules for Section 2.1, 2.2, or 2.3 — all three rules in scope have full demo scenarios

---

## Technical Context

- **Patterns to follow:** Each rule gets `lib/demos/{rule_name}_demos.dart` exporting `final List<DemoScenario> {ruleName}Demos`. Follow the structure of any existing demo file (e.g., `lib/demos/non_text_content_demos.dart`).
- **Stateful demos:** `DemoScenario.badWidget` and `goodWidget` are `Widget Function(BuildContext)` closures. Returning a `StatefulWidget` from these closures is already supported — Slices 2 and 3 require this for timing and animation demos.
- **`MediaQuery` in closures:** The `BuildContext` passed to each closure is live and in-tree, so `MediaQuery.of(context).disableAnimations` works correctly in the good widgets for 2.3.1.
- **Data wiring:** Import new demo lists into `lib/data/wcag_data.dart` and add `rules:` to the Section 2.1, 2.2, and 2.3 entries. These sections currently have no `rules:` key — they are shells waiting for population.
- **Test pattern:** Each demo file gets `test/demos/{rule_name}_demos_test.dart` with exactly 3 tests: scenario count, all widgets non-null, all strings non-empty. Data wiring tests are added to the existing `test/data/wcag_data_test.dart`.
- **Key dependencies:** `lib/data/models.dart` (DemoScenario), `lib/data/wcag_data.dart` (the wiring target), `test/data/wcag_data_test.dart` (the data test file to extend)
- **Risk level:** LOW

[X] Reviewed