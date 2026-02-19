import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 2 private widgets — focus lost after list item deletion
class _BadFocusOnDeleteList extends StatefulWidget {
  const _BadFocusOnDeleteList();
  @override
  State<_BadFocusOnDeleteList> createState() => _BadFocusOnDeleteListState();
}

class _BadFocusOnDeleteListState extends State<_BadFocusOnDeleteList> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _items.map((item) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(item),
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Delete $item',
              onPressed: () {
                setState(() => _items.remove(item));
                // No focus management — focus snaps to top of traversal tree
              },
            ),
          ],
        );
      }).toList(),
    );
  }
}

class _GoodFocusOnDeleteList extends StatefulWidget {
  const _GoodFocusOnDeleteList();
  @override
  State<_GoodFocusOnDeleteList> createState() => _GoodFocusOnDeleteListState();
}

class _GoodFocusOnDeleteListState extends State<_GoodFocusOnDeleteList> {
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(_items.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _deleteItem(int index) {
    final nextIndex = index < _items.length - 1 ? index : index - 1;
    setState(() {
      _items.removeAt(index);
      _focusNodes[index].dispose();
      _focusNodes.removeAt(index);
    });
    if (nextIndex >= 0 && nextIndex < _focusNodes.length) {
      FocusScope.of(context).requestFocus(_focusNodes[nextIndex]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_items.length, (index) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_items[index]),
            IconButton(
              focusNode: _focusNodes[index],
              icon: const Icon(Icons.delete),
              tooltip: 'Delete ${_items[index]}',
              onPressed: () => _deleteItem(index),
            ),
          ],
        );
      }),
    );
  }
}

// Scenario 3 private widgets — background widgets focusable through modal overlay
class _BadModalFocusTrap extends StatefulWidget {
  const _BadModalFocusTrap();
  @override
  State<_BadModalFocusTrap> createState() => _BadModalFocusTrapState();
}

class _BadModalFocusTrapState extends State<_BadModalFocusTrap> {
  bool _modalVisible = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Stack(
        children: [
          // Background content — still in focus tree even when modal is shown
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _modalVisible = true),
                child: const Text('Open modal'),
              ),
              const Text('Background content'),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Background button'),
              ),
            ],
          ),
          if (_modalVisible)
            Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Modal overlay'),
                      TextButton(
                        onPressed: () => setState(() => _modalVisible = false),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _GoodModalFocusTrap extends StatefulWidget {
  const _GoodModalFocusTrap();
  @override
  State<_GoodModalFocusTrap> createState() => _GoodModalFocusTrapState();
}

class _GoodModalFocusTrapState extends State<_GoodModalFocusTrap> {
  bool _modalVisible = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Stack(
        children: [
          // ExcludeFocus prevents background widgets from receiving focus while modal is open
          ExcludeFocus(
            excluding: _modalVisible,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _modalVisible = true),
                  child: const Text('Open modal'),
                ),
                const Text('Background content'),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Background button'),
                ),
              ],
            ),
          ),
          if (_modalVisible)
            Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Modal overlay'),
                      Focus(
                        autofocus: true,
                        child: TextButton(
                          onPressed: () =>
                              setState(() => _modalVisible = false),
                          child: const Text('Close'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

final List<DemoScenario> focusOrderDemos = [
  DemoScenario(
    title: 'Illogical traversal order in a form',
    badWidget: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(children: [
          const Expanded(child: TextField(decoration: InputDecoration(labelText: 'First name'))),
          const SizedBox(width: 8),
          const Expanded(child: TextField(decoration: InputDecoration(labelText: 'Last name'))),
        ]),
        Row(children: [
          const Expanded(child: TextField(decoration: InputDecoration(labelText: 'City'))),
          const SizedBox(width: 8),
          const Expanded(child: TextField(decoration: InputDecoration(labelText: 'Postcode'))),
        ]),
      ],
    ),
    goodWidget: (context) => FocusTraversalGroup(
      policy: OrderedTraversalPolicy(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            Expanded(
              child: FocusTraversalOrder(
                order: const NumericFocusOrder(1),
                child: const TextField(decoration: InputDecoration(labelText: 'First name')),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FocusTraversalOrder(
                order: const NumericFocusOrder(2),
                child: const TextField(decoration: InputDecoration(labelText: 'Last name')),
              ),
            ),
          ]),
          Row(children: [
            Expanded(
              child: FocusTraversalOrder(
                order: const NumericFocusOrder(3),
                child: const TextField(decoration: InputDecoration(labelText: 'City')),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FocusTraversalOrder(
                order: const NumericFocusOrder(4),
                child: const TextField(decoration: InputDecoration(labelText: 'Postcode')),
              ),
            ),
          ]),
        ],
      ),
    ),
    badCode: '''// No traversal policy — focus hops left-right across unrelated rows
Column(children: [
  Row(children: [TextField(label: 'First name'), TextField(label: 'Last name')]),
  Row(children: [TextField(label: 'City'),       TextField(label: 'Postcode')]),
])''',
    goodCode: '''// OrderedTraversalPolicy + NumericFocusOrder forces top-to-bottom sequence
FocusTraversalGroup(
  policy: OrderedTraversalPolicy(),
  child: Column(children: [
    Row(children: [
      FocusTraversalOrder(order: NumericFocusOrder(1), child: TextField(label: 'First name')),
      FocusTraversalOrder(order: NumericFocusOrder(2), child: TextField(label: 'Last name')),
    ]),
    Row(children: [
      FocusTraversalOrder(order: NumericFocusOrder(3), child: TextField(label: 'City')),
      FocusTraversalOrder(order: NumericFocusOrder(4), child: TextField(label: 'Postcode')),
    ]),
  ]),
)''',
    explanation:
        'WCAG 2.4.3 requires that if a screen can be navigated sequentially and the '
        'navigation sequence affects meaning, elements receive focus in an order '
        'that preserves meaning. A two-column form without a traversal policy causes '
        'focus to jump left-right between unrelated fields (e.g., First name → City → '
        'Last name → Postcode). Wrapping the form in FocusTraversalGroup with '
        'OrderedTraversalPolicy and assigning NumericFocusOrder values forces the '
        'swipe order to match the logical reading sequence, so screen reader users '
        'move through fields in the same order a sighted user reads them.',
  ),
  DemoScenario(
    title: 'Focus jumps to top after list item deletion',
    badWidget: (context) => const _BadFocusOnDeleteList(),
    goodWidget: (context) => const _GoodFocusOnDeleteList(),
    badCode: '''// No focus management — after deletion focus returns to top of screen
setState(() => items.remove(item));''',
    goodCode: '''// Explicit focus placement — moves focus to adjacent item after deletion
void _deleteItem(int index) {
  final nextIndex = index < _items.length - 1 ? index : index - 1;
  setState(() {
    _items.removeAt(index);
    _focusNodes.removeAt(index);
  });
  if (nextIndex >= 0) FocusScope.of(context).requestFocus(_focusNodes[nextIndex]);
}''',
    explanation:
        'When a focusable widget is removed from the tree, the operating system '
        'returns focus to the top of the traversal tree by default. For a screen '
        'reader user mid-list this is disorienting — they lose their position and '
        'must navigate back. WCAG 2.4.3 requires focus order to preserve meaning. '
        'Calling FocusScope.of(context).requestFocus(nextNode) immediately after '
        'setState keeps the user at the same logical position in the list: the '
        'next item if one exists, or the previous item if the deleted row was last.',
  ),
  DemoScenario(
    title: 'Background widgets focusable through modal overlay',
    badWidget: (context) => const _BadModalFocusTrap(),
    goodWidget: (context) => const _GoodModalFocusTrap(),
    badCode: '''// Background buttons remain in focus tree when modal is shown
Stack(children: [
  Column(children: [ElevatedButton(...), Text(...), ElevatedButton(...)]),
  if (_modalVisible) Container(child: Card(child: TextButton(child: Text('Close')))),
])''',
    goodCode: '''// ExcludeFocus removes background widgets from traversal while modal is open
Stack(children: [
  ExcludeFocus(
    excluding: _modalVisible,
    child: Column(children: [ElevatedButton(...), Text(...), ElevatedButton(...)]),
  ),
  if (_modalVisible)
    Container(child: Card(child: Focus(autofocus: true, child: TextButton(...)))),
])''',
    explanation:
        'When a modal overlay is visible, WCAG 2.4.3 requires that focus be '
        'contained within the modal — background content must not be reachable. '
        'Without ExcludeFocus, a screen reader user can swipe past the modal and '
        'interact with widgets "behind" it, which is both confusing and a '
        'potential security issue. Wrapping the background in '
        'ExcludeFocus(excluding: _modalVisible) removes it from the traversal '
        'graph whenever the modal is open. Setting autofocus: true on a Focus '
        'ancestor inside the modal ensures focus enters the modal immediately '
        'when it appears, so the screen reader announces the overlay.',
  ),
];
