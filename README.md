# WCAG Accessibility Demo

A Flutter app that demonstrates every [WCAG 2.2 Level A](https://www.w3.org/TR/WCAG22/) success criterion relevant to mobile apps — as interactive **bad vs. good** widget pairs with code snippets and explanations.

## What it is

Each WCAG rule is shown as a live, side-by-side demo: the inaccessible pattern on the left and the accessible fix on the right. Tap any rule to see the widgets in action, read the code diff, and understand *why* the accessible version passes the criterion.

```
Perceivable  →  Operable  →  Understandable  →  Robust
    1.1.1           2.1.1           3.1.1          4.1.2
    1.3.x           2.1.2           3.2.x
    1.4.1           2.1.4           3.3.x
                    2.2.x
                    2.3.1
                    2.4.x
                    2.5.x
```

## Running the app

```bash
flutter pub get
flutter run
```

## Running tests

```bash
flutter test
```

148 tests covering demo scenario structure, data wiring, screens, and widgets.

## Project structure

```
lib/
  data/         # WCAG data model + registry (wcag_data.dart)
  demos/        # One file per rule — bad/good widget pairs + code + explanation
  screens/      # Dashboard → Principle → Section → Rule Detail
  widgets/      # Shared UI components
test/
  data/         # Registry structure tests
  demos/        # Per-rule demo list tests
  screens/      # Navigation and rendering tests
  widgets/      # Widget unit tests
```

## Adding a new rule

1. Create `lib/demos/{rule_name}_demos.dart` with a `List<DemoScenario>` export.
2. Wire it into `lib/data/wcag_data.dart` — import + add to the relevant `Section`.
3. Add a test file at `test/demos/{rule_name}_demos_test.dart`.
