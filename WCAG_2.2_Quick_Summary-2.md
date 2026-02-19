# WCAG 2.2 Quick Summary

## Overview
Web Content Accessibility Guidelines (WCAG) 2.2 provides standards for making web content accessible. The guidelines are organized into 4 principles, with success criteria rated at three conformance levels: **A** (minimum), **AA** (mid-range), and **AAA** (highest).

---

## Principle 1: Perceivable
*Information and user interface components must be presentable to users in ways they can perceive.*

### 1.1 Text Alternatives
Provide text alternatives for non-text content.

- **1.1.1 Non-text Content (A)** - All images, controls, and non-text content must have text alternatives that serve the same purpose (except pure decoration, CAPTCHAs with alternatives, or tests that would be invalid in text format).
  - *Example: `<img src="logo.png" alt="Company Name">` instead of `<img src="logo.png">`*

### 1.2 Time-based Media
Provide alternatives for audio and video content.

- **1.2.1 Audio-only and Video-only (Prerecorded) (A)** - Provide text transcripts for audio-only; provide audio track or transcript for video-only.
  - *Example: Podcast episode with downloadable transcript link; silent animation with narration track*
- **1.2.2 Captions (Prerecorded) (A)** - Provide captions for all prerecorded audio in videos.
  - *Example: YouTube video with .srt caption file showing dialogue and sound effects*
- **1.2.3 Audio Description or Media Alternative (Prerecorded) (A)** - Provide audio description or full text alternative for prerecorded videos.
  - *Example: Tutorial video with narration track describing on-screen actions*
- **1.2.4 Captions (Live) (AA)** - Provide captions for all live audio content in synchronized media.
  - *Example: Live webinar with real-time captions displayed*
- **1.2.5 Audio Description (Prerecorded) (AA)** - Provide audio description for all prerecorded video content.
  - *Example: Documentary with narrator describing visual scenes during pauses*
- **1.2.6 Sign Language (Prerecorded) (AAA)** - Provide sign language interpretation for prerecorded audio.
  - *Example: Video with ASL interpreter in corner showing signed translation*
- **1.2.7 Extended Audio Description (Prerecorded) (AAA)** - When pauses in audio are insufficient, provide extended audio description (video can pause to accommodate).
  - *Example: Fast-paced action movie with video pausing to describe complex scenes*
- **1.2.8 Media Alternative (Prerecorded) (AAA)** - Provide full text alternative for all prerecorded synchronized media and video-only content.
  - *Example: Complete screenplay-style transcript with all dialogue and visual descriptions*
- **1.2.9 Audio-only (Live) (AAA)** - Provide text-based alternative for live audio-only content.
  - *Example: Live radio broadcast with real-time text stream*

### 1.3 Adaptable
Create content that can be presented in different ways without losing information.

- **1.3.1 Info and Relationships (A)** - Information, structure, and relationships conveyed through presentation must be programmatically determinable (use proper semantic HTML like headings, lists, tables, form labels).
  - *Example: Use `<h1>`, `<h2>` for headings instead of `<div class="big-text">`; use `<table>` not `<div>` layouts*
- **1.3.2 Meaningful Sequence (A)** - Ensure reading order makes sense when linearized (content order in code matches visual order).
  - *Example: Article with sidebar - code should flow: header → main content → sidebar, even if CSS displays sidebar on left*
- **1.3.3 Sensory Characteristics (A)** - Instructions don't rely solely on sensory characteristics like shape, size, visual location, orientation, or sound (e.g., don't say "click the round button").
  - *Example: "Click Save button" instead of "Click the green button on the right"*
- **1.3.4 Orientation (AA)** - Content doesn't restrict view to a single orientation (portrait/landscape) unless essential.
  - *Example: Website works in both portrait and landscape mode on mobile devices*
- **1.3.5 Identify Input Purpose (AA)** - Input fields collecting user information (name, email, etc.) can be programmatically determined using autocomplete attributes.
  - *Example: `<input type="email" autocomplete="email">` for email field*
- **1.3.6 Identify Purpose (AAA)** - Purpose of UI components, icons, and regions can be programmatically determined.
  - *Example: Using ARIA landmarks like `<nav role="navigation">`, `<main role="main">`*

### 1.4 Distinguishable
Make it easier to see and hear content.

- **1.4.1 Use of Color (A)** - Color is not the only visual means of conveying information (use text labels, patterns, or icons too).
  - *Example: Required fields marked with * and "Required" text, not just red color*
- **1.4.2 Audio Control (A)** - If audio plays automatically for more than 3 seconds, provide controls to pause/stop it or control volume independently.
  - *Example: Background music with visible pause button at page top*
- **1.4.3 Contrast (Minimum) (AA)** - Text has contrast ratio of at least 4.5:1 (3:1 for large text: 18pt+ or 14pt+ bold).
  - *Example: Black text (#000000) on white background (#FFFFFF) = 21:1 ratio ✓*
- **1.4.4 Resize Text (AA)** - Text can be resized up to 200% without assistive technology and without loss of content or functionality.
  - *Example: Browser zoom to 200% doesn't cause text to overflow or disappear*
- **1.4.5 Images of Text (AA)** - Use actual text rather than images of text (except logos or when specific presentation is essential).
  - *Example: Use CSS styled `<h1>` instead of image of stylized heading*
- **1.4.6 Contrast (Enhanced) (AAA)** - Text has contrast ratio of at least 7:1 (4.5:1 for large text).
  - *Example: Dark gray text (#595959) on white = 7:1 ratio ✓*
- **1.4.7 Low or No Background Audio (AAA)** - Audio content with speech has no/minimal background noise, or background is 20dB lower than speech.
  - *Example: Podcast recorded in quiet room with clear voice, minimal music*
- **1.4.8 Visual Presentation (AAA)** - Users can control foreground/background colors, line width (max 80 chars), text alignment (not justified), line spacing (1.5x), and can resize text to 200% without horizontal scrolling.
  - *Example: Article with max-width 80ch, line-height 1.5, left-aligned text*
- **1.4.9 Images of Text (No Exception) (AAA)** - No images of text except for logos or essential presentation.
  - *Example: All headings and body text use HTML/CSS, not image files*
- **1.4.10 Reflow (AA)** - Content can be presented without horizontal scrolling at 320px width (or 256px height for vertical) at 400% zoom, without loss of information.
  - *Example: Responsive design that stacks columns vertically on mobile/zoom*
- **1.4.11 Non-text Contrast (AA)** - UI components and graphical objects have contrast ratio of at least 3:1.
  - *Example: Form input border #757575 on white background = 3.5:1 ✓*
- **1.4.12 Text Spacing (AA)** - No loss of content when users set line height to 1.5x, paragraph spacing to 2x, letter spacing to 0.12x, and word spacing to 0.16x font size.
  - *Example: Text containers expand to accommodate increased spacing, no clipping*
- **1.4.13 Content on Hover or Focus (AA)** - Additional content triggered by hover/focus must be dismissible, hoverable (pointer can move over it), and persistent (remains until user dismisses or no longer valid).
  - *Example: Tooltip appears on button hover, stays visible when hovering tooltip, can be closed with Esc*

---

## Principle 2: Operable
*User interface components and navigation must be operable.*

### 2.1 Keyboard Accessible
Make all functionality available from keyboard.

- **2.1.1 Keyboard (A)** - All functionality is operable through keyboard (except where input depends on path of movement, like drawing).
  - *Example: All buttons, links, forms work with Tab, Enter, Space, Arrow keys*
- **2.1.2 No Keyboard Trap (A)** - Users can navigate away from any component using only keyboard (no focus traps).
  - *Example: Modal dialog can be closed with Esc key, focus returns to page*
- **2.1.3 Keyboard (No Exception) (AAA)** - All functionality operable through keyboard with no exceptions.
  - *Example: Even drawing apps provide keyboard alternatives like coordinate input*
- **2.1.4 Character Key Shortcuts (A)** - Single-key shortcuts can be turned off, remapped, or are only active when component has focus.
  - *Example: Press "S" to search only works when search box is focused, not globally*

### 2.2 Enough Time
Provide users enough time to read and use content.

- **2.2.1 Timing Adjustable (A)** - Users can turn off, adjust (at least 10x), or extend time limits (except real-time events, essential limits, or 20+ hour limits).
  - *Example: Shopping cart timeout shows warning: "Session expires in 2 min - Click to extend"*
- **2.2.2 Pause, Stop, Hide (A)** - Users can pause, stop, or hide moving, blinking, scrolling, or auto-updating content that starts automatically and lasts more than 5 seconds.
  - *Example: Auto-rotating carousel with pause button; stock ticker with stop control*
- **2.2.3 No Timing (AAA)** - No time limits except for real-time events and essential activities.
  - *Example: Online form has no timeout, or saves draft automatically*
- **2.2.4 Interruptions (AAA)** - Users can postpone or suppress interruptions except emergencies.
  - *Example: Chat notifications can be disabled or set to "Do Not Disturb" mode*
- **2.2.5 Re-authenticating (AAA)** - When session expires, users can continue activity without data loss after re-authenticating.
  - *Example: Long form submission - after re-login, all filled data is preserved*
- **2.2.6 Timeouts (AAA)** - Users are warned about data loss due to inactivity (unless data is preserved for 20+ hours of inactivity).
  - *Example: "Your session will expire in 5 minutes due to inactivity"*

### 2.3 Seizures and Physical Reactions
Don't design content that could cause seizures or physical reactions.

- **2.3.1 Three Flashes or Below Threshold (A)** - No content flashes more than 3 times per second or flashes are below general and red flash thresholds.
  - *Example: Animation uses fade transitions instead of rapid flashing*
- **2.3.2 Three Flashes (AAA)** - No content flashes more than 3 times per second.
  - *Example: Lightning effect uses slow fade, not rapid strobe*
- **2.3.3 Animation from Interactions (AAA)** - Motion animation triggered by interaction can be disabled (unless essential).
  - *Example: "Reduce motion" preference disables parallax scrolling effects*

### 2.4 Navigable
Provide ways to help users navigate and find content.

- **2.4.1 Bypass Blocks (A)** - Provide skip links to bypass repeated content blocks (headers, navigation).
  - *Example: "Skip to main content" link at top of page jumps past header/nav*
- **2.4.2 Page Titled (A)** - Web pages have descriptive, unique titles.
  - *Example: `<title>Contact Us - Acme Corp</title>` not just `<title>Page</title>`*
- **2.4.3 Focus Order (A)** - Keyboard focus order is logical and preserves meaning.
  - *Example: Tab order flows: logo → nav → search → main content, matching visual layout*
- **2.4.4 Link Purpose (In Context) (A)** - Purpose of each link is clear from link text alone or from link text + context.
  - *Example: "Read more about our return policy" not just "Click here"*
- **2.4.5 Multiple Ways (AA)** - More than one way to find pages (sitemap, search, navigation menu).
  - *Example: Site has both top navigation menu and search bar*
- **2.4.6 Headings and Labels (AA)** - Headings and labels are descriptive.
  - *Example: "Email Address" label not just "Email"; "Shipping Information" heading not "Info"*
- **2.4.7 Focus Visible (AA)** - Keyboard focus indicator is visible.
  - *Example: Focused button has blue outline: `button:focus { outline: 2px solid blue; }`*
- **2.4.8 Location (AAA)** - Information about user's location in site structure is available.
  - *Example: Breadcrumb trail: Home > Products > Electronics > Laptops*
- **2.4.9 Link Purpose (Link Only) (AAA)** - Purpose of each link is clear from link text alone.
  - *Example: "Download 2024 Annual Report (PDF)" not "Download PDF"*
- **2.4.10 Section Headings (AAA)** - Section headings organize content.
  - *Example: Article uses `<h2>` for each major section: Introduction, Methods, Results*
- **2.4.11 Focus Not Obscured (Minimum) (AA)** - When element receives focus, it's at least partially visible (not fully hidden by other content).
  - *Example: Focused element not completely covered by sticky header*
- **2.4.12 Focus Not Obscured (Enhanced) (AAA)** - When element receives focus, it's fully visible (not obscured at all).
  - *Example: Page scrolls to ensure focused element is completely in viewport*
- **2.4.13 Focus Appearance (AAA)** - Focus indicator has minimum size (at least 2px perimeter or 1px solid outline), adequate contrast (3:1), and isn't obscured.
  - *Example: `button:focus { outline: 2px solid #0066cc; }` with good contrast*

### 2.5 Input Modalities
Make it easier for users to operate functionality through various inputs.

- **2.5.1 Pointer Gestures (A)** - Multi-point or path-based gestures have single-pointer alternative (except when essential).
  - *Example: Pinch-to-zoom map also has +/- buttons; swipe carousel also has arrow buttons*
- **2.5.2 Pointer Cancellation (A)** - For single-pointer functionality, completion happens on up-event, and down-event can be aborted/undone.
  - *Example: Button activates on mouse-up, not mouse-down; dragging off button cancels action*
- **2.5.3 Label in Name (A)** - UI components with visible text labels have accessible names that include the visible text.
  - *Example: Button shows "Submit" and has `aria-label="Submit form"` or just relies on visible text*
- **2.5.4 Motion Actuation (A)** - Functionality triggered by device/user motion can also be operated by UI components and motion can be disabled.
  - *Example: Shake-to-undo also has on-screen "Undo" button; can disable shake gestures in settings*
- **2.5.5 Target Size (Enhanced) (AAA)** - Clickable targets are at least 44×44 CSS pixels (except inline links, user agent controls, or essential presentation).
  - *Example: All buttons and touch targets are minimum 44x44px*
- **2.5.6 Concurrent Input Mechanisms (AAA)** - Don't restrict input modalities (allow both touch and keyboard/mouse simultaneously).
  - *Example: Tablet app works with both touch and Bluetooth keyboard simultaneously*
- **2.5.7 Dragging Movements (AA)** - Functionality using dragging has single-pointer alternative (except when essential).
  - *Example: Drag-and-drop file upload also has "Browse files" button*
- **2.5.8 Target Size (Minimum) (AA)** - Clickable targets are at least 24×24 CSS pixels (with some exceptions).
  - *Example: Mobile menu icons are 24x24px minimum*

---

## Principle 3: Understandable
*Information and user interface operation must be understandable.*

### 3.1 Readable
Make text content readable and understandable.

- **3.1.1 Language of Page (A)** - Default human language of page is programmatically determinable.
  - *Example: `<html lang="en">` for English page; `<html lang="es">` for Spanish*
- **3.1.2 Language of Parts (AA)** - Language of each passage or phrase is programmatically determinable (for content in different languages).
  - *Example: English page with French quote: `<span lang="fr">Bonjour</span>`*
- **3.1.3 Unusual Words (AAA)** - Mechanism available to identify specific definitions of jargon, idioms, and unusual words.
  - *Example: Technical term linked to glossary; hover tooltip with definition*
- **3.1.4 Abbreviations (AAA)** - Mechanism available to identify expanded form or meaning of abbreviations.
  - *Example: First use: "World Wide Web Consortium (W3C)"; later uses: W3C*
- **3.1.5 Reading Level (AAA)** - When text requires reading ability beyond lower secondary education, supplemental content or alternative version is provided.
  - *Example: Medical article includes simplified summary section*
- **3.1.6 Pronunciation (AAA)** - Mechanism available to identify specific pronunciation of words where meaning is ambiguous without it.
  - *Example: "Live" concert vs "live" stream - phonetic guide provided*

### 3.2 Predictable
Make web pages appear and operate in predictable ways.

- **3.2.1 On Focus (A)** - When component receives focus, it doesn't initiate unexpected context change.
  - *Example: Tabbing to a link doesn't automatically open it or navigate away*
- **3.2.2 On Input (A)** - Changing settings of UI component doesn't automatically cause context change unless user is warned.
  - *Example: Selecting dropdown option doesn't auto-submit form; requires "Go" button click*
- **3.2.3 Consistent Navigation (AA)** - Navigation mechanisms repeated on multiple pages occur in same relative order.
  - *Example: Header navigation order stays same across all pages: Home, Products, About, Contact*
- **3.2.4 Consistent Identification (AA)** - Components with same functionality are identified consistently.
  - *Example: All search icons use same magnifying glass symbol and "Search" label throughout site*
- **3.2.5 Change on Request (AAA)** - Context changes occur only on user request or mechanism is available to turn off such changes.
  - *Example: New window only opens when user clicks "Open in new window" button*
- **3.2.6 Consistent Help (A)** - Help mechanisms (contact, human contact, self-help) appear in same order when repeated across pages.
  - *Example: Footer always shows: FAQ, Email Support, Live Chat in that order*

### 3.3 Input Assistance
Help users avoid and correct mistakes.

- **3.3.1 Error Identification (A)** - Errors are automatically detected, and items in error are identified and described in text.
  - *Example: "Email address is invalid. Please enter valid format: name@example.com"*
- **3.3.2 Labels or Instructions (A)** - Labels or instructions are provided when content requires user input.
  - *Example: Password field shows "Must be 8+ characters with 1 number"*
- **3.3.3 Error Suggestion (AA)** - When input error is detected, suggestions for correction are provided (if known and secure to do so).
  - *Example: "Did you mean: john@gmail.com?" for "john@gmial.com"*
- **3.3.4 Error Prevention (Legal, Financial, Data) (AA)** - For legal/financial/data submissions, actions are reversible, verified, or confirmed before finalizing.
  - *Example: Purchase shows review page: "Review order before confirming payment"*
- **3.3.5 Help (AAA)** - Context-sensitive help is available.
  - *Example: "?" icon next to complex field opens help tooltip explaining requirements*
- **3.3.6 Error Prevention (All) (AAA)** - For all submissions requiring user input, actions are reversible, verified, or confirmed.
  - *Example: Comment submission shows "Are you sure?" confirmation dialog*
- **3.3.7 Redundant Entry (A)** - Information previously entered in same process is auto-populated or available for selection (unless essential for security).
  - *Example: Multi-step checkout uses same billing address for shipping by default*
- **3.3.8 Accessible Authentication (Minimum) (AA)** - Authentication doesn't require cognitive function test (like remembering password or solving puzzle) unless alternative provided, help mechanism available, or it recognizes objects/user-provided content.
  - *Example: Login offers biometric, email magic link, or password manager support*
- **3.3.9 Accessible Authentication (Enhanced) (AAA)** - Authentication doesn't require cognitive function test unless it recognizes objects or user-provided content.
  - *Example: Login uses only biometrics or hardware key, no password memorization*

---

## Principle 4: Robust
*Content must be robust enough to be interpreted by a wide variety of user agents, including assistive technologies.*

### 4.1 Compatible
Maximize compatibility with current and future user agents.

- **4.1.1 Parsing (A)** - *[Obsolete and removed in WCAG 2.2]* - Previously required complete start/end tags, unique IDs, and proper nesting.
  - *Example: This criterion no longer applies*
- **4.1.2 Name, Role, Value (A)** - For all UI components, name and role can be programmatically determined; states, properties, and values can be programmatically set; and changes are available to user agents including assistive technologies.
  - *Example: Custom checkbox: `<div role="checkbox" aria-checked="true" aria-label="Subscribe">`*
- **4.1.3 Status Messages (AA)** - Status messages can be programmatically determined through role or properties so they can be presented without receiving focus (using ARIA live regions).
  - *Example: "Item added to cart" message: `<div role="status" aria-live="polite">Item added</div>`*

---

## Key Takeaways

### Conformance Levels
- **Level A**: Essential accessibility features (minimum)
- **Level AA**: Addresses major barriers (standard target)
- **Level AAA**: Highest level of accessibility (enhanced)

### Common Themes
1. **Alternatives**: Provide text alternatives for non-text content, captions for media, audio descriptions for video
2. **Keyboard Access**: Everything must work with keyboard alone
3. **Timing**: Don't impose time limits, or make them adjustable
4. **Visual Design**: Adequate contrast, resizable text, no reliance on color alone
5. **Predictability**: Consistent navigation, clear labels, no unexpected changes
6. **Error Prevention**: Clear error messages, suggestions for fixing, confirmation for important actions
7. **Semantic Structure**: Use proper HTML markup for headings, lists, tables, forms
8. **Focus Management**: Visible focus, logical order, no keyboard traps
9. **Compatibility**: Works with assistive technologies like screen readers

### Most Critical Rules (Level A & AA)
The most commonly targeted level for compliance is **AA**, which includes all Level A criteria plus additional AA criteria. This covers the most significant accessibility barriers while remaining reasonably achievable for most websites.

---

*This summary is based on WCAG 2.2, the most recent version as of the knowledge cutoff. For complete technical details, implementation techniques, and testing procedures, refer to the full WCAG documentation at w3.org/WAI/WCAG22/.*
