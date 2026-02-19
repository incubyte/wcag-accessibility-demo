# Discovery: WCAG 2.2 Level A -- Complete Flutter Demo Coverage

## Why

The app currently demonstrates one WCAG rule (1.1.1 Non-text Content) across four demo scenarios. The goal is to expand it into a comprehensive teaching tool that covers all Flutter-relevant Level A criteria. Level A is the "must have" baseline -- if a Flutter developer learns nothing else about accessibility, they should learn these rules. Completing Level A coverage turns a proof-of-concept into an MVP that delivers real educational value.

## Who

- **Flutter developers** learning accessibility for the first time. They need concrete, side-by-side bad/good examples with real widgets they recognize.
- **QA and accessibility auditors** who want a quick reference for what each WCAG rule looks like in Flutter.
- **Tech leads and reviewers** who want to point junior developers at a living reference when reviewing PRs for accessibility gaps.

## Success Criteria

- Every Flutter-relevant WCAG 2.2 Level A criterion has at least 2 demo scenarios (bad/good pairs) in the app
- A developer can open any rule, see the bad practice, the good practice, the code, and an explanation -- and walk away knowing what to do differently
- Rules that cannot be meaningfully demonstrated in Flutter are explicitly marked as skipped with a reason, so users understand the app's scope
- The app remains a single, browsable reference -- no external dependencies, no backend, no login

## Problem Statement

Flutter developers building accessible apps have no single, interactive reference that shows what WCAG compliance looks like in practice. The WCAG spec itself is abstract and web-centric. Developers need to see "here is the wrong way to build this widget, here is the right way, and here is why" -- for every rule that matters in Flutter. This app fills that gap, starting with the non-negotiable Level A baseline.

## Hypotheses

- H1: All Level A rules under Principles 1 (Perceivable, non-media), 2 (Operable), 3 (Understandable), and 4 (Robust) can be demonstrated with standard Flutter widgets and Semantics properties.
- H2: Time-based media rules (1.2.x) and audio control (1.4.2) cannot be meaningfully demonstrated in a Flutter widget demo context and should be skipped.
- H3: 2-4 demo scenarios per rule is sufficient to teach the concept without overwhelming the user.
- H4: The existing architecture (demo file per rule, wired into wcag_data.dart) scales to 20+ rules without structural changes.

## Out of Scope

- Level AA and Level AAA criteria (future expansion)
- Time-based media rules that require audio/video playback infrastructure
- Automated accessibility testing or linting integration
- Platform-specific accessibility APIs (TalkBack/VoiceOver deep integration)
- Any backend, authentication, or data persistence

---

## WCAG 2.2 Level A -- Full Criteria Assessment

### Principle 1: Perceivable

| # | Name | Section | Verdict | Reason |
|---|------|---------|---------|--------|
| 1.1.1 | Non-text Content | 1.1 Text Alternatives | **DONE** | Already implemented with 4 demo scenarios |
| 1.2.1 | Audio-only and Video-only (Prerecorded) | 1.2 Time-based Media | **Skip** | Requires audio/video playback; not a widget-level concern |
| 1.2.2 | Captions (Prerecorded) | 1.2 Time-based Media | **Skip** | Captioning is a media production concern, not demonstrable with Flutter widgets |
| 1.2.3 | Audio Description or Media Alternative | 1.2 Time-based Media | **Skip** | Requires prerecorded audio/video content and alternative tracks |
| 1.3.1 | Info and Relationships | 1.3 Adaptable | **Include** | Semantics tree structure, headings, form field grouping -- core Flutter accessibility |
| 1.3.2 | Meaningful Sequence | 1.3 Adaptable | **Include** | Reading order via Semantics sortKey and widget tree order |
| 1.3.3 | Sensory Characteristics | 1.3 Adaptable | **Include** | Instructions that rely solely on shape/color/position |
| 1.4.1 | Use of Color | 1.4 Distinguishable | **Include** | Color as sole indicator of state (errors, status, links) |
| 1.4.2 | Audio Control | 1.4 Distinguishable | **Skip** | Requires auto-playing audio; not a widget-level demo |

### Principle 2: Operable

| # | Name | Section | Verdict | Reason |
|---|------|---------|---------|--------|
| 2.1.1 | Keyboard | 2.1 Keyboard Accessible | **Include** | Focus, FocusNode, keyboard navigation of custom widgets |
| 2.1.2 | No Keyboard Trap | 2.1 Keyboard Accessible | **Include** | Demonstrable with focus traversal in dialogs and custom widgets |
| 2.1.4 | Character Key Shortcuts | 2.1 Keyboard Accessible | **Include** | Shortcuts widget, single-key handlers, modifier requirements |
| 2.2.1 | Timing Adjustable | 2.2 Enough Time | **Include** | Session timeouts, auto-advancing content with extend/disable options |
| 2.2.2 | Pause, Stop, Hide | 2.2 Enough Time | **Include** | Auto-scrolling, animations, tickers with pause controls |
| 2.3.1 | Three Flashes or Below Threshold | 2.3 Seizures | **Include** | Animation rate limits, reduced motion awareness via MediaQuery |
| 2.4.1 | Bypass Blocks | 2.4 Navigable | **Include** | Skip-to-content links, Semantics traversal grouping |
| 2.4.2 | Page Titled | 2.4 Navigable | **Include** | Route-level Semantics labels, AppBar title announced |
| 2.4.3 | Focus Order | 2.4 Navigable | **Include** | FocusTraversalGroup, FocusTraversalPolicy, logical tab order |
| 2.4.4 | Link Purpose (In Context) | 2.4 Navigable | **Include** | Descriptive link text vs. "click here" patterns |
| 2.5.1 | Pointer Gestures | 2.5 Input Modalities | **Include** | Multi-point/path gestures with single-pointer alternatives |
| 2.5.2 | Pointer Cancellation | 2.5 Input Modalities | **Include** | onTapUp vs. onTapDown, undo mechanisms |
| 2.5.3 | Label in Name | 2.5 Input Modalities | **Include** | Visible label matching Semantics label |
| 2.5.4 | Motion Actuation | 2.5 Input Modalities | **Include** | Shake-to-undo with button alternative, disableAnimations check |

### Principle 3: Understandable

| # | Name | Section | Verdict | Reason |
|---|------|---------|---------|--------|
| 3.1.1 | Language of Page | 3.1 Readable | **Include** | Locale setting, Semantics textDirection |
| 3.2.1 | On Focus | 3.2 Predictable | **Include** | No context change when a widget receives focus |
| 3.2.2 | On Input | 3.2 Predictable | **Include** | No unexpected navigation/submission when input changes |
| 3.2.6 | Consistent Help | 3.2 Predictable | **Include** | Help mechanisms in consistent locations across screens |
| 3.3.1 | Error Identification | 3.3 Input Assistance | **Include** | Form errors described in text, not just color |
| 3.3.2 | Labels or Instructions | 3.3 Input Assistance | **Include** | InputDecoration.labelText, helperText, hintText |
| 3.3.7 | Redundant Entry | 3.3 Input Assistance | **Include** | Auto-populating previously entered data in multi-step forms |

### Principle 4: Robust

| # | Name | Section | Verdict | Reason |
|---|------|---------|---------|--------|
| 4.1.2 | Name, Role, Value | 4.1 Compatible | **Include** | Semantics properties: label, button, slider, checked, toggled |

---

## Summary

| Category | Count |
|----------|-------|
| Total Level A criteria | 30 |
| Already done | 1 |
| Include (new) | 24 |
| Skip | 5 |
| **Total rules to build** | **24** |

---

## Demo Scenarios Per Rule

### Principle 1: Perceivable (New Rules)

#### 1.3.1 Info and Relationships (3 scenarios)

**Scenario 1: Heading hierarchy with Semantics**
- Bad: `Text('Section Title', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))` -- visually styled as heading but not marked as one in the semantics tree
- Good: `Semantics(header: true, child: Text('Section Title', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)))` -- announces as heading
- Teaches: Visual styling alone does not communicate structure to screen readers

**Scenario 2: Form field grouping with MergeSemantics**
- Bad: A `Column` with a `Text('Full Name')` label and a `TextField` as separate, unlinked nodes in the semantics tree
- Good: `TextField(decoration: InputDecoration(labelText: 'Full Name'))` where the label is programmatically associated
- Teaches: Labels must be programmatically linked, not just visually adjacent

**Scenario 3: List structure with Semantics**
- Bad: A `Column` of `Text` widgets that looks like a list but has no list semantics
- Good: Using `Semantics(liveRegion: false, child: ...)` for containers and `Semantics` annotations on items, or leveraging `ListView` which automatically provides list semantics
- Teaches: Screen readers announce "list, 5 items" only when proper list semantics exist

#### 1.3.2 Meaningful Sequence (2 scenarios)

**Scenario 1: Reading order mismatch with Stack**
- Bad: A `Stack` with `Positioned` children where visual order (top-to-bottom) differs from widget tree order -- screen reader reads them in wrong order
- Good: Same visual layout using `Semantics(sortKey: OrdinalSortKey(n))` to enforce correct reading order
- Teaches: When visual layout diverges from widget tree order, use `OrdinalSortKey` to fix reading sequence

**Scenario 2: Row with reversed semantic order**
- Bad: A `Row` with a price on the left and product name on the right, where screen reader reads price first
- Good: Wrapping children with `Semantics(sortKey: OrdinalSortKey(n))` so name is read before price
- Teaches: Reading order should follow logical meaning, not just visual position

#### 1.3.3 Sensory Characteristics (2 scenarios)

**Scenario 1: Instructions referencing shape only**
- Bad: `Text('Press the round button to submit')` with a round `FloatingActionButton` and no other identifying label
- Good: `Text('Press the "Submit Order" button to submit')` where the instruction references the button's accessible name
- Teaches: Instructions must not rely solely on shape, size, or visual location

**Scenario 2: Instructions referencing position only**
- Bad: `Text('Use the menu on the left')` in a layout where the menu could reflow on different screen sizes
- Good: `Text('Use the navigation menu')` paired with a semantically labeled navigation region
- Teaches: Position-based instructions break when layouts reflow or when users cannot see the screen

#### 1.4.1 Use of Color (3 scenarios)

**Scenario 1: Error indicated by color alone**
- Bad: `TextField` with a red border but no error text -- `decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red)))`
- Good: `TextField(decoration: InputDecoration(errorText: 'Email is required', errorBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red))))` -- color plus text
- Teaches: Color-blind users cannot perceive color-only error states

**Scenario 2: Link distinguished by color alone**
- Bad: `Text('Terms of Service', style: TextStyle(color: Colors.blue))` with no underline or icon
- Good: `Text('Terms of Service', style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline))` -- color plus underline
- Teaches: Links must have a non-color visual distinguisher

**Scenario 3: Status indicator using color alone**
- Bad: A `Container` with a green/red dot to indicate online/offline status
- Good: A `Row` with the colored dot AND a `Text('Online')` / `Text('Offline')` label, plus `Semantics(label: 'Status: Online')`
- Teaches: Status must be conveyed through text or icon in addition to color

---

### Principle 2: Operable

#### 2.1.1 Keyboard (3 scenarios)

**Scenario 1: Custom widget not focusable**
- Bad: A `GestureDetector` wrapping a `Container` styled as a button -- not reachable via keyboard tab
- Good: Using `Focus` widget or replacing with `InkWell` / `ElevatedButton` which are keyboard-focusable by default
- Teaches: Custom tap targets must be focusable; prefer built-in interactive widgets

**Scenario 2: Custom slider without keyboard support**
- Bad: A `GestureDetector` + `CustomPaint` slider that only responds to drag gestures
- Good: Using Flutter's `Slider` widget, or adding `FocusNode` + `RawKeyboardListener` with arrow-key handling to the custom widget
- Teaches: All interactive controls must be operable via keyboard

**Scenario 3: Dismissing an overlay with tap-only**
- Bad: A modal overlay that can only be closed by tapping outside it
- Good: Adding an explicit close button with focus, plus listening for Escape key via `Shortcuts`/`Actions`
- Teaches: Every touch gesture must have a keyboard equivalent

#### 2.1.2 No Keyboard Trap (2 scenarios)

**Scenario 1: Dialog that traps focus**
- Bad: A custom dialog built with `Stack`/`Positioned` that captures focus but provides no way to exit via keyboard
- Good: Using `showDialog` which provides built-in focus trapping AND Escape-to-dismiss behavior
- Teaches: Dialogs must allow keyboard users to exit; Flutter's built-in dialogs handle this correctly

**Scenario 2: Custom dropdown that traps focus**
- Bad: A custom dropdown overlay where Tab cycles through options endlessly with no way to dismiss
- Good: Adding Escape key handling to close the dropdown and return focus to the trigger
- Teaches: Any component that restricts focus must provide an obvious keyboard exit

#### 2.1.4 Character Key Shortcuts (2 scenarios)

**Scenario 1: Single character key shortcut without modifier**
- Bad: `Shortcuts(shortcuts: {SingleActivator(LogicalKeyboardKey.keyS): SaveIntent()})` -- bare "S" key triggers save, conflicting with text input
- Good: `Shortcuts(shortcuts: {SingleActivator(LogicalKeyboardKey.keyS, control: true): SaveIntent()})` -- Ctrl+S triggers save
- Teaches: Single character shortcuts interfere with speech input and typing; require modifier keys

**Scenario 2: No ability to remap or disable shortcut**
- Bad: Hardcoded shortcut with no user-facing setting to turn it off
- Good: A shortcut wrapped in a condition check, with a settings toggle to disable it
- Teaches: Users must be able to turn off or remap character key shortcuts

#### 2.2.1 Timing Adjustable (2 scenarios)

**Scenario 1: Auto-logout with no warning**
- Bad: A `Timer` that navigates away after 30 seconds with no warning or extension option
- Good: A `Timer` that shows a warning dialog at 20 seconds with "Extend time" button, resetting the timer
- Teaches: Time limits must be adjustable -- warn before expiry and allow extension

**Scenario 2: Auto-advancing carousel with no control**
- Bad: A `PageView` that auto-advances every 3 seconds with no way to pause or control timing
- Good: Same carousel with visible pause/play controls and a setting to adjust or disable auto-advance
- Teaches: Users need control over time-dependent content

#### 2.2.2 Pause, Stop, Hide (2 scenarios)

**Scenario 1: Auto-scrolling text with no pause**
- Bad: A `SingleChildScrollView` with an `AnimationController` that continuously scrolls a news ticker
- Good: Same ticker with a visible "Pause" button that stops the animation, plus auto-pause on focus
- Teaches: Moving content must have a mechanism to pause, stop, or hide it

**Scenario 2: Looping animation with no stop control**
- Bad: An `AnimatedContainer` or `Lottie` animation that loops indefinitely
- Good: The animation plays once, or has a visible stop button, or respects `MediaQuery.disableAnimations`
- Teaches: Auto-playing animations that last more than 5 seconds must be stoppable

#### 2.3.1 Three Flashes or Below Threshold (2 scenarios)

**Scenario 1: Rapidly flashing widget**
- Bad: An `AnimationController` toggling a widget's visibility at high frequency (more than 3 times per second)
- Good: Animation rate limited to below 3 flashes per second, or using `MediaQuery.of(context).disableAnimations` to skip the animation entirely
- Teaches: Content must not flash more than 3 times per second; respect platform reduced-motion settings

**Scenario 2: Ignoring reduced motion preference**
- Bad: A flashing alert indicator that ignores `MediaQuery.disableAnimations`
- Good: Checking `MediaQuery.of(context).disableAnimations` and replacing the flash with a static icon + text
- Teaches: Always check and respect the user's reduced motion preference

#### 2.4.1 Bypass Blocks (2 scenarios)

**Scenario 1: No skip mechanism for repeated navigation**
- Bad: A screen with a long navigation header where keyboard/screen-reader users must tab through every item to reach content
- Good: A `Semantics` node at the top that acts as "Skip to content", or grouping the navigation with `Semantics(container: true, explicitChildNodes: true)` so it can be skipped as a block
- Teaches: Repeated blocks of content need a skip mechanism

**Scenario 2: Unlabeled regions**
- Bad: Multiple `Column` sections with no semantic grouping -- screen reader user has no landmark navigation
- Good: Wrapping content regions in `Semantics(label: 'Main content')`, `Semantics(label: 'Navigation')` to create landmarks
- Teaches: Semantic regions let assistive technology users jump between content blocks

#### 2.4.2 Page Titled (2 scenarios)

**Scenario 1: Screen with no semantic title**
- Bad: A `Scaffold` with no `AppBar` and no `Semantics` route label -- screen reader announces nothing when the route opens
- Good: Wrapping the route in `Semantics(namesRoute: true, label: 'Order History', child: ...)` or using `AppBar(title: Text('Order History'))`
- Teaches: Every screen/route must have a descriptive title announced to assistive technology

**Scenario 2: Generic or missing AppBar title**
- Bad: `AppBar(title: Text('Page'))` -- non-descriptive title
- Good: `AppBar(title: Text('Order History - 3 orders'))` -- descriptive, contextualized title
- Teaches: Titles should describe the page's content or purpose specifically

#### 2.4.3 Focus Order (3 scenarios)

**Scenario 1: Illogical tab order**
- Bad: A form where tab order jumps from "Name" to "Submit" to "Email" because of widget tree structure mismatching visual layout
- Good: Using `FocusTraversalGroup` with `OrderedTraversalPolicy` to enforce Name > Email > Submit order
- Teaches: Focus order must match the logical reading/interaction sequence

**Scenario 2: Focus lost after action**
- Bad: Deleting a list item causes focus to jump to the top of the screen
- Good: After deletion, programmatically moving focus to the next item with `FocusScope.of(context).requestFocus(nextItemFocusNode)`
- Teaches: Focus management after dynamic content changes is essential

**Scenario 3: Overlapping focus regions**
- Bad: A `Stack` layout where hidden widgets behind a modal still receive focus
- Good: Using `ExcludeFocus` or `FocusTraversalGroup` to exclude background content from focus traversal when a modal is shown
- Teaches: Background content behind overlays must be excluded from the focus order

#### 2.4.4 Link Purpose (In Context) (2 scenarios)

**Scenario 1: Vague link text**
- Bad: `TextButton(onPressed: ..., child: Text('Click here'))` with no surrounding context
- Good: `TextButton(onPressed: ..., child: Text('View order #1234 details'))` -- link text describes destination
- Teaches: Link text must describe where it goes or what it does, without relying on surrounding text

**Scenario 2: Repeated identical links**
- Bad: A list of products where every row has a `TextButton(child: Text('View'))` -- screen reader announces "View, View, View"
- Good: Each button has `Semantics(label: 'View Blue Widget details')` or uses `Text('View Blue Widget')` so each link is distinct
- Teaches: When multiple links exist, each must be distinguishable by its accessible name

#### 2.5.1 Pointer Gestures (2 scenarios)

**Scenario 1: Pinch-to-zoom with no alternative**
- Bad: A `GestureDetector(onScaleUpdate: ...)` for zooming an image with no single-pointer alternative
- Good: Adding zoom-in / zoom-out buttons alongside the pinch gesture, using `IconButton` widgets
- Teaches: Multi-point gestures must have single-pointer alternatives

**Scenario 2: Swipe-to-delete with no alternative**
- Bad: `Dismissible` widget as the only way to delete an item
- Good: `Dismissible` plus a delete `IconButton` in the row, or a long-press context menu
- Teaches: Path-based gestures (swipe) must have a simple tap/click alternative

#### 2.5.2 Pointer Cancellation (2 scenarios)

**Scenario 1: Action triggered on pointer down**
- Bad: `Listener(onPointerDown: (e) => deleteItem())` -- action fires immediately on touch, no chance to cancel
- Good: `GestureDetector(onTap: () => deleteItem())` -- onTap fires on pointer up, allowing cancel by dragging away
- Teaches: Destructive actions should fire on up-event, not down-event, so users can cancel by moving away

**Scenario 2: No undo for irreversible action**
- Bad: A "Send" button that immediately sends with no confirmation or undo
- Good: A "Send" button that shows a brief "Undo" SnackBar for 5 seconds before committing
- Teaches: For critical actions, provide an undo mechanism as a safety net

#### 2.5.3 Label in Name (2 scenarios)

**Scenario 1: Visible text does not match semantic label**
- Bad: A button shows "Search" visually but has `Semantics(label: 'Find items in catalog')` -- voice control users say "tap Search" and nothing happens
- Good: `Semantics(label: 'Search')` matching the visible text, or `Semantics(label: 'Search items in catalog')` starting with the visible text
- Teaches: The accessible name must contain the visible label text so voice control commands work

**Scenario 2: Icon button with mismatched tooltip**
- Bad: A magnifying glass icon with `tooltip: 'Go'` -- visual affordance says "search", accessible name says "go"
- Good: `IconButton(icon: Icon(Icons.search), tooltip: 'Search')` -- tooltip matches the icon's commonly understood meaning
- Teaches: Tooltips (which become accessible names for icon buttons) must match the visual meaning

#### 2.5.4 Motion Actuation (2 scenarios)

**Scenario 1: Shake to undo with no button alternative**
- Bad: Using `SensorManager` / device motion to detect shake for undo, with no on-screen alternative
- Good: Shake-to-undo still works, but an "Undo" button is also present in the UI
- Teaches: Motion-triggered features must have a UI control alternative

**Scenario 2: Tilt to scroll with no disable option**
- Bad: Device tilt changes the scroll position with no way to turn it off
- Good: A settings toggle to disable motion-based scrolling, defaulting to off
- Teaches: Users must be able to disable motion actuation to prevent accidental triggering

---

### Principle 3: Understandable

#### 3.1.1 Language of Page (2 scenarios)

**Scenario 1: No locale set on MaterialApp**
- Bad: `MaterialApp(home: MyScreen())` with no `locale` or `Localizations` -- assistive technology cannot determine the language
- Good: `MaterialApp(locale: Locale('en', 'US'), supportedLocales: [...], home: MyScreen())` -- language is explicitly set
- Teaches: Screen readers use the app's locale to select the correct pronunciation engine

**Scenario 2: Mixed language content without annotation**
- Bad: A `Text` widget containing Spanish text in an English app with no language annotation
- Good: Wrapping foreign-language text in `Semantics(textDirection: TextDirection.ltr, label: ...)` with appropriate locale context, or using `Localizations.override`
- Teaches: When content is in a different language than the page, it should be annotated

#### 3.2.1 On Focus (2 scenarios)

**Scenario 1: Navigation triggered on focus**
- Bad: A `Focus(onFocusChange: (hasFocus) { if (hasFocus) Navigator.push(...); })` -- receiving focus navigates to a new screen
- Good: The widget receives focus without side effects; navigation happens only on explicit activation (tap/Enter)
- Teaches: Receiving focus must never trigger a change of context (navigation, modal, form submission)

**Scenario 2: Dropdown opens on focus**
- Bad: A custom dropdown that expands its option list when it receives focus
- Good: The dropdown only expands when the user explicitly activates it (tap or Enter key)
- Teaches: Focus should highlight or indicate selection readiness, not trigger actions

#### 3.2.2 On Input (2 scenarios)

**Scenario 1: Form submits when last field is filled**
- Bad: A `TextField(onChanged: (v) { if (v.length == 5) submitForm(); })` that auto-submits a zip code field
- Good: The field accepts input without side effects; submission happens via an explicit "Submit" button
- Teaches: Changing a form input value must not automatically trigger navigation or submission

**Scenario 2: Radio button triggers navigation**
- Bad: A `Radio(onChanged: (v) { Navigator.push(...); })` that navigates to a new page on selection
- Good: Radio selection updates the UI state only; navigation happens via a separate "Continue" button
- Teaches: Input changes should update state, not trigger context changes

#### 3.2.6 Consistent Help (2 scenarios)

**Scenario 1: Help link in different positions across screens**
- Bad: Screen A has a help icon in the AppBar leading position, Screen B has it in the bottom nav, Screen C has it in-body -- users cannot reliably find help
- Good: Every screen has a help icon in the AppBar trailing actions position, consistently placed
- Teaches: Help mechanisms must appear in the same relative location across pages

**Scenario 2: Inconsistent help contact method**
- Bad: One screen shows a phone number, another shows an email, another shows a chat widget -- all for the same support function
- Good: All screens use the same help pattern (e.g., a "Contact Support" button that opens the same help modal)
- Teaches: If help is available on multiple pages, it should work the same way each time

#### 3.3.1 Error Identification (3 scenarios)

**Scenario 1: Error shown only with color**
- Bad: `TextField` border turns red on validation failure, but no error message text is provided
- Good: `TextField(decoration: InputDecoration(errorText: 'Please enter a valid email address'))` -- text describes the error
- Teaches: Errors must be identified in text, not just color or iconography

**Scenario 2: Error not announced to screen reader**
- Bad: Error text appears visually but is not in the semantics tree or is not announced as a live region
- Good: Error wrapped in `Semantics(liveRegion: true, child: Text('Error: Email is invalid'))` so screen readers announce it immediately
- Teaches: Dynamic error messages should be live regions so assistive technology announces them

**Scenario 3: Vague error message**
- Bad: `Text('Error')` -- tells the user something is wrong but not what or where
- Good: `Text('Email field: Please enter a valid email address (e.g., name@example.com)')` -- identifies the field and the problem
- Teaches: Error messages must identify the field and describe the problem specifically

#### 3.3.2 Labels or Instructions (3 scenarios)

**Scenario 1: TextField with no label**
- Bad: `TextField()` with only a `hintText` that disappears on input -- user cannot recall what the field is for
- Good: `TextField(decoration: InputDecoration(labelText: 'Email address', hintText: 'e.g., name@example.com'))` -- persistent label
- Teaches: hintText is not a substitute for labelText; labels must persist while typing

**Scenario 2: Required field with no indication**
- Bad: A required field with no asterisk, no "required" label, no helper text -- user only learns it's required after submission fails
- Good: `InputDecoration(labelText: 'Phone number *', helperText: 'Required. Include country code.')` -- marked as required with format instructions
- Teaches: Required fields must be identified before the user attempts to submit

**Scenario 3: Complex input with no instructions**
- Bad: A date field expecting `MM/DD/YYYY` with no format hint
- Good: `InputDecoration(labelText: 'Date of birth', helperText: 'Format: MM/DD/YYYY')` -- expected format is described
- Teaches: When input requires a specific format, instructions must be provided upfront

#### 3.3.7 Redundant Entry (2 scenarios)

**Scenario 1: Re-entering email across steps**
- Bad: A multi-step form where the user enters their email on Step 1, then must type it again on Step 3 for confirmation
- Good: Step 3 auto-populates the email from Step 1, with the option to edit if needed
- Teaches: Information previously entered in the same session should be auto-populated or selectable

**Scenario 2: Shipping/billing address duplication**
- Bad: Separate shipping and billing address forms that must both be filled out manually even when identical
- Good: A "Same as shipping address" checkbox that copies the shipping address into the billing fields
- Teaches: Provide mechanisms to reuse previously entered data to reduce redundant effort

---

### Principle 4: Robust

#### 4.1.2 Name, Role, Value (4 scenarios)

**Scenario 1: Custom button without semantics**
- Bad: `GestureDetector(onTap: ..., child: Container(decoration: ..., child: Text('Save')))` -- no button role in semantics
- Good: `Semantics(button: true, label: 'Save', child: GestureDetector(onTap: ..., child: Container(...)))` or just use `ElevatedButton`
- Teaches: Custom interactive widgets must declare their role (button, checkbox, slider, etc.) in the semantics tree

**Scenario 2: Custom toggle without state**
- Bad: A custom toggle built with `GestureDetector` + `AnimatedContainer` that has no `Semantics(toggled: ...)` -- screen reader cannot tell if it's on or off
- Good: `Semantics(toggled: isOn, label: 'Dark mode', child: ...)` or use `Switch` widget
- Teaches: Stateful controls must expose their current value to assistive technology

**Scenario 3: Custom slider without value**
- Bad: A `CustomPaint` slider with `GestureDetector` that shows a value visually but does not expose it semantically
- Good: `Semantics(value: '50%', increasedValue: '55%', decreasedValue: '45%', label: 'Volume', slider: true, child: ...)` or use `Slider` widget
- Teaches: Range controls must expose their current value, min, and max to the semantics tree

**Scenario 4: Custom checkbox without checked state**
- Bad: A custom checkbox using `Icon(isChecked ? Icons.check_box : Icons.check_box_outline_blank)` with `GestureDetector` but no `Semantics(checked: ...)`
- Good: `Semantics(checked: isChecked, label: 'Agree to terms', child: ...)` or use `Checkbox` widget
- Teaches: Custom checkboxes must expose their checked/unchecked state

---

## Milestone Map

### Phase 1: Perceivable (Level A) -- Remaining Rules
**Status**: Section 1.1 done. Sections 1.2 skipped (media). Sections 1.3 and 1.4 are new work.

Rules to build:
- 1.3.1 Info and Relationships (3 scenarios)
- 1.3.2 Meaningful Sequence (2 scenarios)
- 1.3.3 Sensory Characteristics (2 scenarios)
- 1.4.1 Use of Color (3 scenarios)

**Scope**: 4 rules, 10 demo scenarios

### Phase 2a: Operable -- Keyboard + Timing + Seizures
Rules to build:
- 2.1.1 Keyboard (3 scenarios)
- 2.1.2 No Keyboard Trap (2 scenarios)
- 2.1.4 Character Key Shortcuts (2 scenarios)
- 2.2.1 Timing Adjustable (2 scenarios)
- 2.2.2 Pause, Stop, Hide (2 scenarios)
- 2.3.1 Three Flashes or Below Threshold (2 scenarios)

**Scope**: 6 rules, 13 demo scenarios

### Phase 2b: Operable -- Navigation + Input Modalities
Rules to build:
- 2.4.1 Bypass Blocks (2 scenarios)
- 2.4.2 Page Titled (2 scenarios)
- 2.4.3 Focus Order (3 scenarios)
- 2.4.4 Link Purpose (In Context) (2 scenarios)
- 2.5.1 Pointer Gestures (2 scenarios)
- 2.5.2 Pointer Cancellation (2 scenarios)
- 2.5.3 Label in Name (2 scenarios)
- 2.5.4 Motion Actuation (2 scenarios)

**Scope**: 8 rules, 17 demo scenarios

### Phase 3: Understandable (Level A)
Rules to build:
- 3.1.1 Language of Page (2 scenarios)
- 3.2.1 On Focus (2 scenarios)
- 3.2.2 On Input (2 scenarios)
- 3.2.6 Consistent Help (2 scenarios)
- 3.3.1 Error Identification (3 scenarios)
- 3.3.2 Labels or Instructions (3 scenarios)
- 3.3.7 Redundant Entry (2 scenarios)

**Scope**: 7 rules, 16 demo scenarios

### Phase 4: Robust (Level A)
Rules to build:
- 4.1.2 Name, Role, Value (4 scenarios)

**Scope**: 1 rule, 4 demo scenarios

---

## Scope Summary

| Phase | Principle | New Rules | Demo Scenarios |
|-------|-----------|-----------|----------------|
| 1 | Perceivable (remaining) | 4 | 10 |
| 2a | Operable: Keyboard + Timing | 7 | 15 |
| 2b | Operable: Navigation + Input | 7 | 15 |
| 3 | Understandable | 7 | 16 |
| 4 | Robust | 1 | 4 |
| **Total** | | **24 new + 1 done** | **60 new scenarios** |

Each demo scenario follows the established pattern from 1.1.1:
- `DemoScenario` with `title`, `badWidget`, `goodWidget`, `badCode`, `goodCode`, `explanation`
- New demo file per rule in `lib/demos/`
- Rule wired into `wcag_data.dart` with scenarios list

## Resolved Decisions

- **Skipped media rules** (1.2.x, 1.4.2): Show in the app as grayed-out entries with a brief "not applicable to Flutter" note. Educational value -- users understand the full scope of Level A even when some rules don't apply.
- **Phase 2 split**: Operable is split into 2a (Keyboard Accessible + Enough Time + Seizures: rules 2.1.x, 2.2.x, 2.3.x) and 2b (Navigable + Input Modalities: rules 2.4.x, 2.5.x) for manageable delivery.
- **Stateful demos**: Some rules (2.2.1 Timing, 2.2.2 Pause/Stop) need interactive/animated scenarios. Technical approach will be decided during spec/architecture for Phase 2a.
- **Cross-screen demos** (3.2.6 Consistent Help): Will be addressed in Phase 3 spec -- may use a mini multi-screen demo within the scenario block.

## Revised Assessment

Size: **EPIC** -- 5 phases (1, 2a, 2b, 3, 4), 24 new rules, 60 demo scenarios. Each phase is feature-sized.
Greenfield: **No** -- expanding an existing, well-structured app with an established pattern.

---

<div align="center">

[X] Reviewed

</div>
