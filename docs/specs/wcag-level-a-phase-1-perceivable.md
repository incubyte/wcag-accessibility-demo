# Spec: WCAG Level A Phase 1 — Remaining Perceivable Rules

## Overview

Complete the Perceivable principle by adding all remaining Level A rules (1.3.1, 1.3.2, 1.3.3, 1.4.1) with 10 demo scenarios, plus placeholder entries for 4 time-based media rules (1.2.1, 1.2.2, 1.2.3, 1.4.2) that are not applicable to a Flutter demo app.

---

## Slice 1: Section 1.3 Adaptable + Section 1.2 Placeholders

Add the three Adaptable rules with 7 demo scenarios. Add Section 1.2 Time-based Media with 3 placeholder rules that have no scenarios.

### Acceptance Criteria

- [x] Section 1.3 appears in the Perceivable principle screen and navigates to a section screen listing rules 1.3.1, 1.3.2, and 1.3.3
- [x] Rule 1.3.1 "Info and Relationships" has 3 demo scenarios (heading hierarchy, form field grouping, list structure) each showing bad/good widget, bad/good code, and explanation
- [x] Rule 1.3.2 "Meaningful Sequence" has 2 demo scenarios (stack reading order, row semantic order) each showing bad/good widget, bad/good code, and explanation
- [x] Rule 1.3.3 "Sensory Characteristics" has 2 demo scenarios (shape-only reference, position-only reference) each showing bad/good widget, bad/good code, and explanation
- [x] Section 1.2 lists rules 1.2.1, 1.2.2, and 1.2.3 as placeholder rules with empty scenarios and a description explaining why they are not applicable to a Flutter demo
- [x] Tapping a placeholder rule (empty scenarios) does not navigate to the rule detail screen — the card visually indicates the rule is not interactive (reduced opacity or similar)

---

## Slice 2: Section 1.4 Distinguishable + 1.4.2 Placeholder

Add rule 1.4.1 Use of Color with 3 demo scenarios. Add rule 1.4.2 Audio Control as a placeholder.

### Acceptance Criteria

- [x] Section 1.4 appears in the Perceivable principle screen and navigates to a section screen listing rules 1.4.1 and 1.4.2
- [x] Rule 1.4.1 "Use of Color" has 3 demo scenarios (error by color only, link by color only, status by color only) each showing bad/good widget, bad/good code, and explanation
- [x] Rule 1.4.2 "Audio Control" appears as a placeholder rule with empty scenarios and a not-applicable description
- [x] Dashboard auto-enables the Perceivable principle (already works via existing logic that enables principles with content)

---

## Out of Scope

- Rules from Operable, Understandable, or Robust principles
- Level AA or AAA rules
- Audio/video playback for time-based media rules (these are explicitly placeholder-only)
- Changes to existing screens (dashboard, principle, rule detail) beyond making placeholder rules non-tappable
- Automated accessibility testing or TalkBack/VoiceOver verification

## Technical Context

- **Patterns to follow:** Each rule's demos go in a new file under `lib/demos/` (e.g., `info_and_relationships_demos.dart`), following the exact structure of `lib/demos/non_text_content_demos.dart` — a top-level `final List<DemoScenario>` variable with `badWidget`, `goodWidget`, `badCode`, `goodCode`, and `explanation` per scenario.
- **Data wiring:** Import demo lists into `lib/data/wcag_data.dart` and wire them into the corresponding `Rule` entries within the existing `Section` entries for 1.2, 1.3, and 1.4.
- **Placeholder rules:** Use `Rule(...)` with default empty `scenarios` list. Add the not-applicable explanation in the `description` field.
- **Non-tappable placeholders:** `RuleCard` and/or `SectionScreen` need a small change: when `rule.scenarios.isEmpty`, pass `onTap: null` and visually dim the card.
- **Key dependencies:** `lib/data/models.dart` (Principle, Section, Rule, DemoScenario), `lib/widgets/rule_card.dart`, `lib/screens/section_screen.dart`
- **Risk level:** LOW

---

- [X] Reviewed
