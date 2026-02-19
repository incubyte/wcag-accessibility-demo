# TDD Plan: WCAG Level A Phase 1 -- Slice 1 (Section 1.3 Adaptable + Section 1.2 Placeholders)

## Execution Instructions
Read this plan. Work on every item in order.
Mark each checkbox done as you complete it ([ ] -> [x]).
Continue until all items are done.
If stuck after 3 attempts, mark with a warning and move to the next independent step.

## Context
- **Source**: `docs/specs/wcag-level-a-phase-1-perceivable.md`
- **Slice**: Slice 1 -- Section 1.3 Adaptable + Section 1.2 Placeholders
- **Risk**: LOW
- **Acceptance Criteria**:
  1. Section 1.3 appears in the Perceivable principle screen and navigates to a section screen listing rules 1.3.1, 1.3.2, and 1.3.3
  2. Rule 1.3.1 "Info and Relationships" has 3 demo scenarios (heading hierarchy, form field grouping, list structure) each showing bad/good widget, bad/good code, and explanation
  3. Rule 1.3.2 "Meaningful Sequence" has 2 demo scenarios (stack reading order, row semantic order) each showing bad/good widget, bad/good code, and explanation
  4. Rule 1.3.3 "Sensory Characteristics" has 2 demo scenarios (shape-only reference, position-only reference) each showing bad/good widget, bad/good code, and explanation
  5. Section 1.2 lists rules 1.2.1, 1.2.2, and 1.2.3 as placeholder rules with empty scenarios and a description explaining why they are not applicable
  6. Tapping a placeholder rule (empty scenarios) does not navigate -- card visually indicates it is not interactive (reduced opacity)

## Codebase Analysis

### File Structure
- New files:
  - `lib/demos/info_and_relationships_demos.dart`
  - `lib/demos/meaningful_sequence_demos.dart`
  - `lib/demos/sensory_characteristics_demos.dart`
  - `test/demos/info_and_relationships_demos_test.dart`
  - `test/demos/meaningful_sequence_demos_test.dart`
  - `test/demos/sensory_characteristics_demos_test.dart`
- Modified files:
  - `lib/data/wcag_data.dart` -- add rules to sections 1.2 and 1.3
  - `lib/widgets/rule_card.dart` -- visual dimming for non-tappable rules
  - `lib/screens/section_screen.dart` -- pass null onTap for empty-scenario rules
  - `test/data/wcag_data_test.dart` -- test new rules are wired
  - `test/widgets/rule_card_test.dart` -- test dimming behavior
  - `test/screens/section_screen_test.dart` -- test placeholder behavior

### Test Infrastructure
- Framework: flutter_test
- Run command: `flutter test`
- Existing tests: 45 passing
- Pattern: follow `test/demos/non_text_content_demos_test.dart` exactly for demo tests

### Module Boundaries (from `.claude/BOUNDARIES.md`)
- `demos/` depends on: data (for DemoScenario model)
- `data/` depends on: demos (for wiring scenarios into rules)
- `widgets/` depends on: data
- `screens/` depends on: data, widgets

---

## Behavior 1: Info and Relationships demo scenarios are defined

**Given** a new demo file for rule 1.3.1
**When** I import `infoAndRelationshipsDemos`
**Then** it contains exactly 3 scenarios with correct titles, non-null widget builders, and non-empty code/explanation

- [ ] **RED**: Write failing test
  - Location: `test/demos/info_and_relationships_demos_test.dart`
  - Test name: `test('defines exactly 3 demo scenarios')`
  - Import `infoAndRelationshipsDemos` from the new demo file
  - Assert `length == 3`
  - Second test: `test('all scenarios have non-null widget builders')`
  - Loop through scenarios, assert `badWidget` and `goodWidget` are not null
  - Third test: `test('all scenarios have non-empty code and explanation')`
  - Loop through, assert `badCode`, `goodCode`, `explanation` are non-empty
  - Follow the exact pattern from `test/demos/non_text_content_demos_test.dart`

- [ ] **RUN**: Confirm tests FAIL (file does not exist yet)

- [ ] **GREEN**: Create `lib/demos/info_and_relationships_demos.dart`
  - Export `final List<DemoScenario> infoAndRelationshipsDemos` with 3 scenarios:
    1. "Heading hierarchy with Semantics" -- bad: styled Text only, good: Semantics(header: true, child: Text(...))
    2. "Form field grouping" -- bad: separate Text + TextField, good: TextField with InputDecoration(labelText:)
    3. "List structure with Semantics" -- bad: Column of Text widgets, good: ListView
  - Each scenario has badWidget, goodWidget, badCode, goodCode, explanation
  - Follow the exact structure of `lib/demos/non_text_content_demos.dart`

- [ ] **RUN**: Confirm all 3 tests PASS

- [ ] **REFACTOR**: None needed -- straightforward data file

- [ ] **COMMIT**: "feat: add Info and Relationships demo scenarios for rule 1.3.1"

---

## Behavior 2: Meaningful Sequence demo scenarios are defined

**Given** a new demo file for rule 1.3.2
**When** I import `meaningfulSequenceDemos`
**Then** it contains exactly 2 scenarios with correct structure

- [ ] **RED**: Write failing test
  - Location: `test/demos/meaningful_sequence_demos_test.dart`
  - Same 3-test pattern as Behavior 1 but expecting `length == 2`
  - Scenario titles: "Reading order mismatch with Stack" and "Row with reversed semantic order" (or similar)

- [ ] **RUN**: Confirm tests FAIL

- [ ] **GREEN**: Create `lib/demos/meaningful_sequence_demos.dart`
  - Export `final List<DemoScenario> meaningfulSequenceDemos` with 2 scenarios:
    1. Stack reading order -- bad: Positioned children in wrong order, good: OrdinalSortKey
    2. Row semantic order -- bad: price before name, good: OrdinalSortKey fixes order

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: add Meaningful Sequence demo scenarios for rule 1.3.2"

---

## Behavior 3: Sensory Characteristics demo scenarios are defined

**Given** a new demo file for rule 1.3.3
**When** I import `sensoryCharacteristicsDemos`
**Then** it contains exactly 2 scenarios with correct structure

- [ ] **RED**: Write failing test
  - Location: `test/demos/sensory_characteristics_demos_test.dart`
  - Same 3-test pattern, expecting `length == 2`
  - Scenario titles: shape-only reference and position-only reference

- [ ] **RUN**: Confirm tests FAIL

- [ ] **GREEN**: Create `lib/demos/sensory_characteristics_demos.dart`
  - Export `final List<DemoScenario> sensoryCharacteristicsDemos` with 2 scenarios:
    1. Shape-only reference -- bad: "Press the round button", good: "Press the Submit Order button"
    2. Position-only reference -- bad: "Use the menu on the left", good: "Use the navigation menu"

- [ ] **RUN**: Confirm tests PASS

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: add Sensory Characteristics demo scenarios for rule 1.3.3"

---

## Behavior 4: Section 1.3 has rules 1.3.1, 1.3.2, 1.3.3 wired with demos

**Given** the wcag data registry
**When** I access Section 1.3 (index 2 of Principle 1)
**Then** it contains 3 rules with correct numbers, names, levels, and scenario counts

- [ ] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart`
  - Add to existing group:
  - Test name: `test('Section 1.3 Adaptable has rules 1.3.1, 1.3.2, and 1.3.3 with demos')`
  - Access `wcagPrinciples[0].sections[2]` (Section 1.3)
  - Assert `rules.length == 3`
  - Assert rule numbers are '1.3.1', '1.3.2', '1.3.3'
  - Assert rule names are 'Info and Relationships', 'Meaningful Sequence', 'Sensory Characteristics'
  - Assert all have `level == 'A'`
  - Assert scenario counts: 3, 2, 2

- [ ] **RUN**: Confirm test FAILS (Section 1.3 currently has no rules)

- [ ] **GREEN**: Modify `lib/data/wcag_data.dart`
  - Import the 3 new demo files
  - Add `rules: [...]` to the Section 1.3 entry with 3 Rule objects
  - Wire each Rule's `scenarios:` to the corresponding demo list

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: wire Section 1.3 rules with demo scenarios in wcag_data"

---

## Behavior 5: Section 1.2 has 3 placeholder rules with empty scenarios

**Given** the wcag data registry
**When** I access Section 1.2 (index 1 of Principle 1)
**Then** it contains 3 rules with correct metadata, empty scenarios, and not-applicable descriptions

- [ ] **RED**: Write failing test
  - Location: `test/data/wcag_data_test.dart`
  - Test name: `test('Section 1.2 Time-based Media has 3 placeholder rules with empty scenarios')`
  - Access `wcagPrinciples[0].sections[1]` (Section 1.2)
  - Assert `rules.length == 3`
  - Assert rule numbers are '1.2.1', '1.2.2', '1.2.3'
  - Assert each rule has `scenarios.isEmpty == true`
  - Assert each rule's description contains 'not' or 'cannot' (indicating not-applicable explanation)

- [ ] **RUN**: Confirm test FAILS (Section 1.2 currently has no rules)

- [ ] **GREEN**: Modify `lib/data/wcag_data.dart`
  - Add `rules: [...]` to the Section 1.2 entry with 3 Rule objects
  - Each Rule has no `scenarios:` parameter (defaults to empty list)
  - Descriptions explain why each rule is not applicable to a Flutter demo:
    - 1.2.1 "Audio-only and Video-only (Prerecorded)" -- requires audio/video playback infrastructure
    - 1.2.2 "Captions (Prerecorded)" -- captioning is a media production concern
    - 1.2.3 "Audio Description or Media Alternative (Prerecorded)" -- requires audio/video content

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed

- [ ] **COMMIT**: "feat: add Section 1.2 placeholder rules with not-applicable descriptions"

---

## Behavior 6: RuleCard renders with reduced opacity when onTap is null

**Given** a RuleCard with `onTap: null`
**When** the widget renders
**Then** the card has reduced opacity (0.5) to visually indicate it is not interactive

- [ ] **RED**: Write failing test
  - Location: `test/widgets/rule_card_test.dart`
  - Test name: `testWidgets('renders with reduced opacity when onTap is null')`
  - Create a Rule with empty scenarios
  - Pump `RuleCard(rule: rule, onTap: null)`
  - Find an `Opacity` widget with `opacity == 0.5` wrapping the card content
  - Also add: `testWidgets('renders with full opacity when onTap is provided')`
  - Pump `RuleCard(rule: rule, onTap: () {})` and assert no reduced opacity (opacity == 1.0 or no Opacity widget)

- [ ] **RUN**: Confirm test FAILS (RuleCard currently has no opacity logic)

- [ ] **GREEN**: Modify `lib/widgets/rule_card.dart`
  - Wrap the Card (or its content) in `Opacity(opacity: onTap == null ? 0.5 : 1.0, child: ...)`

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: Check if the Opacity widget approach is clean or if using `AnimatedOpacity` or just color changes would be better. Keep it simple -- `Opacity` is fine for this.

- [ ] **COMMIT**: "feat: RuleCard shows reduced opacity when not interactive"

---

## Behavior 7: SectionScreen passes null onTap for rules with empty scenarios

**Given** a Section with both populated and empty-scenario rules
**When** the SectionScreen renders
**Then** rules with scenarios are tappable (navigate to detail); rules without scenarios are not tappable

- [ ] **RED**: Write failing test
  - Location: `test/screens/section_screen_test.dart`
  - Test name: `testWidgets('placeholder rules with empty scenarios are not tappable')`
  - Use `wcagPrinciples[0].sections[1]` (Section 1.2 with placeholder rules) -- this depends on Behavior 5 being done
  - Pump `SectionScreen(section: section)`
  - Find text for rule 1.2.1 name, tap it
  - Assert we do NOT navigate away (still on SectionScreen, no RuleDetailScreen)
  - Also test: `testWidgets('Section 1.3 rules with scenarios navigate to rule detail')`
  - Use `wcagPrinciples[0].sections[2]` (Section 1.3)
  - Tap rule 1.3.1 name, assert navigation to RuleDetailScreen

- [ ] **RUN**: Confirm test FAILS (SectionScreen currently always passes onTap)

- [ ] **GREEN**: Modify `lib/screens/section_screen.dart`
  - In the itemBuilder, conditionally pass onTap:
  - `onTap: rule.scenarios.isEmpty ? null : () => _navigateToRuleDetail(context, rule)`

- [ ] **RUN**: Confirm test PASSES

- [ ] **REFACTOR**: None needed -- single-line conditional change

- [ ] **COMMIT**: "feat: SectionScreen does not navigate for placeholder rules with empty scenarios"

---

## Edge Cases (LOW risk -- minimal)

- [ ] **RED**: Test -- `test('RuleCard with null onTap does not invoke callback on tap')`
  - Location: `test/widgets/rule_card_test.dart`
  - Pump RuleCard with `onTap: null`, tap it, assert no error and no navigation
  - (This likely already works since InkWell with null onTap is a no-op, but confirm it)

- [ ] **GREEN -> REFACTOR**: Should pass without changes if Behavior 6 is done correctly. If InkWell with null onTap still responds, guard it.

- [ ] **COMMIT**: "test: edge case for non-tappable RuleCard"

---

## Final Check

- [ ] **Run full test suite**: `flutter test` -- all tests pass (existing 45 + new tests)
- [ ] **Review test names**: Read them top to bottom -- do they describe the feature clearly?
- [ ] **Review implementation**: No dead code, no unused imports, demo content matches spec descriptions

## Test Summary
| Category | # Tests | Status |
|----------|---------|--------|
| Demo scenarios (3 files x 3 tests) | 9 | |
| Data wiring (2 tests) | 2 | |
| RuleCard opacity (2 tests) | 2 | |
| SectionScreen navigation (2 tests) | 2 | |
| Edge cases | 1 | |
| **Total** | **16** | |

---

- [X] Reviewed
