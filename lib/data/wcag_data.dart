import 'package:wcag_accessibility_demo/data/models.dart';
import 'package:wcag_accessibility_demo/demos/info_and_relationships_demos.dart';
import 'package:wcag_accessibility_demo/demos/meaningful_sequence_demos.dart';
import 'package:wcag_accessibility_demo/demos/non_text_content_demos.dart';
import 'package:wcag_accessibility_demo/demos/sensory_characteristics_demos.dart';
import 'package:wcag_accessibility_demo/demos/character_key_shortcuts_demos.dart';
import 'package:wcag_accessibility_demo/demos/keyboard_demos.dart';
import 'package:wcag_accessibility_demo/demos/no_keyboard_trap_demos.dart';
import 'package:wcag_accessibility_demo/demos/bypass_blocks_demos.dart';
import 'package:wcag_accessibility_demo/demos/focus_order_demos.dart';
import 'package:wcag_accessibility_demo/demos/link_purpose_demos.dart';
import 'package:wcag_accessibility_demo/demos/page_titled_demos.dart';
import 'package:wcag_accessibility_demo/demos/label_in_name_demos.dart';
import 'package:wcag_accessibility_demo/demos/motion_actuation_demos.dart';
import 'package:wcag_accessibility_demo/demos/pause_stop_hide_demos.dart';
import 'package:wcag_accessibility_demo/demos/pointer_cancellation_demos.dart';
import 'package:wcag_accessibility_demo/demos/pointer_gestures_demos.dart';
import 'package:wcag_accessibility_demo/demos/three_flashes_demos.dart';
import 'package:wcag_accessibility_demo/demos/timing_adjustable_demos.dart';
import 'package:wcag_accessibility_demo/demos/use_of_color_demos.dart';
import 'package:wcag_accessibility_demo/demos/language_of_page_demos.dart';
import 'package:wcag_accessibility_demo/demos/on_focus_demos.dart';
import 'package:wcag_accessibility_demo/demos/on_input_demos.dart';
import 'package:wcag_accessibility_demo/demos/consistent_help_demos.dart';
import 'package:wcag_accessibility_demo/demos/error_identification_demos.dart';
import 'package:wcag_accessibility_demo/demos/labels_or_instructions_demos.dart';
import 'package:wcag_accessibility_demo/demos/redundant_entry_demos.dart';
import 'package:wcag_accessibility_demo/demos/name_role_value_demos.dart';

final List<Principle> wcagPrinciples = [
  Principle(
    id: 'p1',
    number: 1,
    name: 'Perceivable',
    description:
        'Information and user interface components must be presentable to users in ways they can perceive.',
    sections: [
      Section(
        id: 's1_1',
        number: '1.1',
        name: 'Text Alternatives',
        description: 'Provide text alternatives for non-text content.',
        rules: [
          Rule(
            id: 'r1_1_1',
            number: '1.1.1',
            name: 'Non-text Content',
            level: 'A',
            description:
                'All images, controls, and non-text content must have text alternatives that serve the same purpose.',
            scenarios: nonTextContentDemos,
          ),
        ],
      ),
      Section(
        id: 's1_2',
        number: '1.2',
        name: 'Time-based Media',
        description: 'Provide alternatives for audio and video content.',
        rules: [
          Rule(
            id: 'r1_2_1',
            number: '1.2.1',
            name: 'Audio-only and Video-only (Prerecorded)',
            level: 'A',
            description:
                'Not applicable to Flutter widget demos. This rule requires '
                'alternatives for prerecorded audio-only and video-only content, '
                'which involves audio/video playback infrastructure.',
          ),
          Rule(
            id: 'r1_2_2',
            number: '1.2.2',
            name: 'Captions (Prerecorded)',
            level: 'A',
            description:
                'Not applicable to Flutter widget demos. This rule requires '
                'captions for prerecorded video content. Captioning is a media '
                'production concern outside the scope of widget-level demos.',
          ),
          Rule(
            id: 'r1_2_3',
            number: '1.2.3',
            name: 'Audio Description or Media Alternative (Prerecorded)',
            level: 'A',
            description:
                'Not applicable to Flutter widget demos. This rule requires '
                'audio descriptions for prerecorded video, which needs audio/video '
                'content and alternative tracks.',
          ),
        ],
      ),
      Section(
        id: 's1_3',
        number: '1.3',
        name: 'Adaptable',
        description:
            'Create content that can be presented in different ways without losing information.',
        rules: [
          Rule(
            id: 'r1_3_1',
            number: '1.3.1',
            name: 'Info and Relationships',
            level: 'A',
            description:
                'Information, structure, and relationships conveyed through '
                'presentation can be programmatically determined or are available in text.',
            scenarios: infoAndRelationshipsDemos,
          ),
          Rule(
            id: 'r1_3_2',
            number: '1.3.2',
            name: 'Meaningful Sequence',
            level: 'A',
            description:
                'When the sequence in which content is presented affects its meaning, '
                'a correct reading sequence can be programmatically determined.',
            scenarios: meaningfulSequenceDemos,
          ),
          Rule(
            id: 'r1_3_3',
            number: '1.3.3',
            name: 'Sensory Characteristics',
            level: 'A',
            description:
                'Instructions provided for understanding and operating content do not '
                'rely solely on sensory characteristics such as shape, color, size, '
                'visual location, orientation, or sound.',
            scenarios: sensoryCharacteristicsDemos,
          ),
        ],
      ),
      Section(
        id: 's1_4',
        number: '1.4',
        name: 'Distinguishable',
        description: 'Make it easier to see and hear content.',
        rules: [
          Rule(
            id: 'r1_4_1',
            number: '1.4.1',
            name: 'Use of Color',
            level: 'A',
            description:
                'Color is not used as the only visual means of conveying information, '
                'indicating an action, prompting a response, or distinguishing a visual element.',
            scenarios: useOfColorDemos,
          ),
          Rule(
            id: 'r1_4_2',
            number: '1.4.2',
            name: 'Audio Control',
            level: 'A',
            description:
                'Not applicable to Flutter widget demos. This rule requires a mechanism '
                'to pause, stop, or control the volume of audio that plays automatically, '
                'which involves audio playback infrastructure not present in widget-level demos.',
          ),
        ],
      ),
    ],
  ),
  Principle(
    id: 'p2',
    number: 2,
    name: 'Operable',
    description:
        'User interface components and navigation must be operable.',
    sections: [
      Section(
        id: 's2_1',
        number: '2.1',
        name: 'Keyboard Accessible',
        description: 'Make all functionality available from keyboard.',
        rules: [
          Rule(
            id: 'r2_1_1',
            number: '2.1.1',
            name: 'Keyboard',
            level: 'A',
            description:
                'All functionality of the content is operable through a keyboard interface without requiring specific timings for individual keystrokes.',
            scenarios: keyboardDemos,
          ),
          Rule(
            id: 'r2_1_2',
            number: '2.1.2',
            name: 'No Keyboard Trap',
            level: 'A',
            description:
                'If keyboard focus can be moved to a component, then focus can be moved away from it using only a keyboard, and the user is not trapped.',
            scenarios: noKeyboardTrapDemos,
          ),
          Rule(
            id: 'r2_1_4',
            number: '2.1.4',
            name: 'Character Key Shortcuts',
            level: 'A',
            description:
                'If a keyboard shortcut is implemented using only letter, punctuation, number, or symbol characters, a mechanism exists to turn off, remap, or activate it only on focus.',
            scenarios: characterKeyShortcutsDemos,
          ),
        ],
      ),
      Section(
        id: 's2_2',
        number: '2.2',
        name: 'Enough Time',
        description: 'Provide users enough time to read and use content.',
        rules: [
          Rule(
            id: 'r2_2_1',
            number: '2.2.1',
            name: 'Timing Adjustable',
            level: 'A',
            description:
                'For each time limit set by content, the user must be able '
                'to turn off, adjust, or extend the time limit before it expires.',
            scenarios: timingAdjustableDemos,
          ),
          Rule(
            id: 'r2_2_2',
            number: '2.2.2',
            name: 'Pause, Stop, Hide',
            level: 'A',
            description:
                'For any moving, blinking, or scrolling information that starts '
                'automatically and lasts more than five seconds, there must be a '
                'mechanism to pause, stop, or hide it.',
            scenarios: pauseStopHideDemos,
          ),
        ],
      ),
      Section(
        id: 's2_3',
        number: '2.3',
        name: 'Seizures and Physical Reactions',
        description:
            'Do not design content that could cause seizures or physical reactions.',
        rules: [
          Rule(
            id: 'r2_3_1',
            number: '2.3.1',
            name: 'Three Flashes or Below Threshold',
            level: 'A',
            description:
                'Content does not contain anything that flashes more than three '
                'times in any one second period, or the flash is below the general '
                'flash and red flash thresholds.',
            scenarios: threeFlashesDemos,
          ),
        ],
      ),
      Section(
        id: 's2_4',
        number: '2.4',
        name: 'Navigable',
        description:
            'Provide ways to help users navigate and find content.',
        rules: [
          Rule(
            id: 'r2_4_1',
            number: '2.4.1',
            name: 'Bypass Blocks',
            level: 'A',
            description:
                'A mechanism is available to bypass blocks of content that are '
                'repeated on multiple pages. On mobile, this means grouping '
                'repeated navigation into named Semantics containers so screen '
                'reader users can jump between landmarks rather than swiping '
                'through every item.',
            scenarios: bypassBlocksDemos,
          ),
          Rule(
            id: 'r2_4_2',
            number: '2.4.2',
            name: 'Page Titled',
            level: 'A',
            description:
                'Every screen or page has a title that describes its topic or '
                'purpose. In Flutter, use Semantics(namesRoute: true, label: ...) '
                'or a descriptive AppBar title so assistive technology can '
                'announce where the user is when a route opens.',
            scenarios: pageTitledDemos,
          ),
          Rule(
            id: 'r2_4_3',
            number: '2.4.3',
            name: 'Focus Order',
            level: 'A',
            description:
                'If a screen can be navigated sequentially and the navigation '
                'sequence affects meaning, focusable components receive focus '
                'in an order that preserves meaning and operability. On mobile, '
                'swipe traversal order must match logical reading order. Use '
                'FocusTraversalGroup with OrderedTraversalPolicy and '
                'FocusTraversalOrder to control sequence, and call '
                'FocusScope.requestFocus() to manage focus after dynamic '
                'changes such as item deletion or overlay transitions.',
            scenarios: focusOrderDemos,
          ),
          Rule(
            id: 'r2_4_4',
            number: '2.4.4',
            name: 'Link Purpose (In Context)',
            level: 'A',
            description:
                'The purpose of each link or interactive control can be '
                'determined from the link text alone, or from the link text '
                'together with its programmatically determined context. In '
                'Flutter, use descriptive button labels or Semantics(label: ...) '
                'to provide a unique accessible name when multiple controls '
                'share identical visible text.',
            scenarios: linkPurposeDemos,
          ),
        ],
      ),
      Section(
        id: 's2_5',
        number: '2.5',
        name: 'Input Modalities',
        description:
            'Make it easier for users to operate functionality through various inputs.',
        rules: [
          Rule(
            id: 'r2_5_1',
            number: '2.5.1',
            name: 'Pointer Gestures',
            level: 'A',
            description:
                'All functionality that uses multi-point or path-based gestures '
                'can also be operated with a single pointer without a path-based '
                'gesture. On mobile, any feature requiring pinch, swipe, or other '
                'complex touch gestures must have a single-tap alternative such '
                'as buttons.',
            scenarios: pointerGesturesDemos,
          ),
          Rule(
            id: 'r2_5_2',
            number: '2.5.2',
            name: 'Pointer Cancellation',
            level: 'A',
            description:
                'For functionality that can be operated using a single pointer, '
                'at least one of the following is true: no down-event, abort/undo, '
                'up-reversal, or essential. Prefer using the pointer up-event '
                '(GestureDetector.onTap) over the down-event (Listener.onPointerDown) '
                'and provide an undo path for irreversible actions.',
            scenarios: pointerCancellationDemos,
          ),
          Rule(
            id: 'r2_5_3',
            number: '2.5.3',
            name: 'Label in Name',
            level: 'A',
            description:
                'For user interface components with labels that include text or '
                'images of text, the accessible name contains the visible text. '
                'In Flutter, ensure Semantics.label and Tooltip.message contain '
                'the visible text of the control rather than replacing it with '
                'an unrelated phrase.',
            scenarios: labelInNameDemos,
          ),
          Rule(
            id: 'r2_5_4',
            number: '2.5.4',
            name: 'Motion Actuation',
            level: 'A',
            description:
                'Functionality triggered by device motion (shaking, tilting) must '
                'also be operable through user interface components, and must be '
                'able to be disabled to prevent accidental activation. In Flutter, '
                'always provide a button alternative for any motion-triggered action '
                'and include a setting to disable motion input.',
            scenarios: motionActuationDemos,
          ),
        ],
      ),
    ],
  ),
  Principle(
    id: 'p3',
    number: 3,
    name: 'Understandable',
    description:
        'Information and user interface operation must be understandable.',
    sections: [
      Section(
        id: 's3_1',
        number: '3.1',
        name: 'Readable',
        description: 'Make text content readable and understandable.',
        rules: [
          Rule(
            id: 'r3_1_1',
            number: '3.1.1',
            name: 'Language of Page',
            level: 'A',
            description:
                'The default human language of each Web page can be '
                'programmatically determined. In Flutter, set locale on '
                'MaterialApp so screen readers select the correct '
                'pronunciation engine.',
            scenarios: languageOfPageDemos,
          ),
        ],
      ),
      Section(
        id: 's3_2',
        number: '3.2',
        name: 'Predictable',
        description:
            'Make web pages appear and operate in predictable ways.',
        rules: [
          Rule(
            id: 'r3_2_1',
            number: '3.2.1',
            name: 'On Focus',
            level: 'A',
            description:
                'Any component that can receive focus does not initiate '
                'a change of context when it receives focus. In Flutter, '
                'never trigger navigation or dialogs from onFocusChange — '
                'act only on explicit user activation.',
            scenarios: onFocusDemos,
          ),
          Rule(
            id: 'r3_2_2',
            number: '3.2.2',
            name: 'On Input',
            level: 'A',
            description:
                'Changing the setting of any user interface component '
                'does not automatically cause a change of context unless '
                'the user has been advised in advance. In Flutter, use '
                'onChanged only for local state updates and require an '
                'explicit button tap to trigger navigation or submission.',
            scenarios: onInputDemos,
          ),
          Rule(
            id: 'r3_2_6',
            number: '3.2.6',
            name: 'Consistent Help',
            level: 'A',
            description:
                'If a help mechanism is provided across multiple screens, '
                'it appears in the same relative location on each screen. '
                'Added in WCAG 2.2. In Flutter, place help IconButtons '
                'consistently in AppBar actions across all screens.',
            scenarios: consistentHelpDemos,
          ),
        ],
      ),
      Section(
        id: 's3_3',
        number: '3.3',
        name: 'Input Assistance',
        description: 'Help users avoid and correct mistakes.',
        rules: [
          Rule(
            id: 'r3_3_1',
            number: '3.3.1',
            name: 'Error Identification',
            level: 'A',
            description:
                'If an input error is automatically detected, the item in '
                'error is identified and described to the user in text. In '
                'Flutter, use InputDecoration.errorText and '
                'Semantics(liveRegion: true) so screen readers announce '
                'errors when they appear.',
            scenarios: errorIdentificationDemos,
          ),
          Rule(
            id: 'r3_3_2',
            number: '3.3.2',
            name: 'Labels or Instructions',
            level: 'A',
            description:
                'Labels or instructions are provided when content requires '
                'user input. In Flutter, use InputDecoration.labelText for '
                'a persistent label and helperText to communicate '
                'requirements such as format or mandatory fields.',
            scenarios: labelsOrInstructionsDemos,
          ),
          Rule(
            id: 'r3_3_7',
            number: '3.3.7',
            name: 'Redundant Entry',
            level: 'A',
            description:
                'Information previously entered by the user and required '
                'again in the same process is auto-populated or selectable. '
                'Added in WCAG 2.2. In Flutter, carry values across steps '
                'using widget state and pre-fill later fields.',
            scenarios: redundantEntryDemos,
          ),
        ],
      ),
    ],
  ),
  Principle(
    id: 'p4',
    number: 4,
    name: 'Robust',
    description:
        'Content must be robust enough to be interpreted by a wide variety of user agents, including assistive technologies.',
    sections: [
      Section(
        id: 's4_1',
        number: '4.1',
        name: 'Compatible',
        description:
            'Maximize compatibility with current and future user agents.',
        rules: [
          Rule(
            id: 'r4_1_2',
            number: '4.1.2',
            name: 'Name, Role, Value',
            level: 'A',
            description:
                'All user interface components must have a name, role, and value that can be programmatically determined and set.',
            scenarios: nameRoleValueDemos,
          ),
        ],
      ),
    ],
  ),
];
