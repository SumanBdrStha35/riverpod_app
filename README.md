# Flutter Riverpod State Management

A beginner-friendly Flutter application that demonstrates multiple ways to use
Riverpod to manage and read state.

The project shows:

- How to make providers available to the whole app with `ProviderScope`
- How to declare immutable values with `Provider`
- How to declare mutable state with `StateProvider`
- How to read provider values from stateful and stateless widgets
- How to rebuild only the widgets that depend on a provider
- How increment, decrement, and switch actions update the UI

## Packages

- `flutter_riverpod` provides Riverpod widgets and state management APIs.
- `riverpod` provides the provider types used by the app.
- `material_ui` provides the Material widgets and classes used in the source files.

## Project structure

```text
lib/
|-- main.dart
|-- state_provider.dart
`-- home_page.dart
```

## Application setup — `lib/main.dart`

`main()` calls `runApp(const MyApp())` to start the application.

`MyApp` is a `StatelessWidget` that wraps `MaterialApp` with `ProviderScope`:

```dart
return ProviderScope(
  child: MaterialApp(
    title: 'Flutter Demo',
    theme: ThemeData(primarySwatch: Colors.blue),
    home: const MyHomePage(title: 'Flutter Demo Home Page'),
  ),
);
```

`ProviderScope` stores the state of every provider in the app. It is placed at
the root of the widget tree so that descendants can read and watch providers.
It is required when using Riverpod; reading a provider without a
`ProviderScope` can cause an error.

The app imports `lib/state_provider.dart`, which contains the active
`MyHomePage` implementation.

The commented `import 'home_page.dart';` shows that `home_page.dart` is an
earlier provider example that is not used by the active application.

## Basic `Provider` examples — `lib/home_page.dart`

This file contains an earlier learning example for immutable providers.

```dart
final helo = Provider<String>((ref) => "Hell00, Suman!");
final helo2 = Provider<int>((ref) => 32);
```

`helo` provides a `String`, while `helo2` provides an `int`. Both are values
that do not expose a notifier for changing their state.

### Reading providers in a `ConsumerStatefulWidget`

`MyHomePage` extends `ConsumerStatefulWidget` instead of `StatefulWidget`:

```dart
class MyHomePage extends ConsumerStatefulWidget
```

Its state extends `ConsumerState<MyHomePage>`. This gives the state class access
to `ref`, a `WidgetRef` that can read and watch providers.

Inside `build()`, the example uses `ref.watch()`:

```dart
final hello = ref.watch(helo);
final hello2 = ref.watch(helo2);
```

`ref.watch()` subscribes the state to provider changes and rebuilds the widget
when an observed value changes. The values are then displayed with `Text`.

### Reading providers in a `ConsumerWidget`

The file also includes a commented-out `ConsumerWidget` example. This
alternative is suitable for a stateless widget:

```dart
class MyHomePage extends ConsumerWidget

Widget build(BuildContext context, WidgetRef ref)
```

The `WidgetRef` parameter is passed to `build()`, so `ref.watch(helo)` and
`ref.watch(helo2)` can read the provider values directly.

The comments explain that `WidgetRef` can also be used by widget methods, but
provider values should normally be read with `ref.watch()` in `build()` when the
widget needs to rebuild. `ref.read()` is useful for event handlers and actions
that do not need a subscription.

## Mutable `StateProvider` example — `lib/state_provider.dart`

This file contains the active counter and switch implementation.

```dart
final counter = StateProvider<int>((ref) => 2);
final switchState = StateProvider<bool>((ref) => false);
```

- `counter` starts at `2` and exposes an integer state that can be changed.
- `switchState` starts at `false` and controls the switch value.

`StateProvider` creates a provider with a notifier. `ref.read(... .notifier).state`
is used to replace or update the state:

```dart
ref.read(counter.notifier).state++;
ref.read(counter.notifier).state--;
ref.read(switchState.notifier).state = value;
```

## Counter UI

`MyHomePage` is a `ConsumerStatefulWidget`, and `_MyHomePageState` extends
`ConsumerState<MyHomePage>`.

The page contains:

- An app bar using `widget.title`
- A centered column
- A title text
- A counter value from the `counter` provider
- An increase button
- A decrease button
- A switch controlled by the `switchState` provider

The increase button increments `counter` by one. The decrease button decrements
it by one. Both state updates notify the widgets that watch `counter`.

The switch calls `onChanged` with the new boolean value and assigns that value
to `switchState.notifier.state`.

## Rebuilding only dependent widgets

The file initially demonstrates a full rebuild approach in its commented code.
In that version, `ref.watch(counter)` is called inside `_MyHomePageState.build()`.
When `counter` changes, the complete `Scaffold` rebuilds. This is why the
commented print statement is printed again for the entire widget.

The active implementation uses nested `Consumer` widgets instead:

```dart
Consumer(
  builder: (context, ref, child) {
    final hlo = ref.watch(counter);
    return Text(
      '$hlo',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  },
)
```

This limits the rebuild to the `Text` that displays the counter. The switch has
a separate `Consumer`, so only that switch rebuilds when `switchState` changes.

As a result:

- Changing the counter rebuilds only the counter `Text`.
- Changing the switch rebuilds only the switch `Consumer`.
- Pressing the buttons does not rebuild the complete `Scaffold`.
- The comments use print statements to demonstrate which part of the widget tree
  rebuilds and to compare the stateful and targeted-consumer approaches.

The following calls show the two intended rebuild behaviors:

```dart
ref.watch(counter);      // Listen for counter changes and rebuild a scoped widget.
ref.read(counter.notifier).state++; // Change counter state in an event handler.
```

## Run the app

From the project root:

```sh
flutter pub get
flutter run
```

Run the tests with:

```sh
flutter test
```

## Key Riverpod concepts used

| Concept | Purpose |
| --- | --- |
| `ProviderScope` | Makes providers available throughout the widget tree |
| `Provider<T>` | Provides a value that is not directly mutable through a notifier |
| `StateProvider<T>` | Provides mutable state for simple values |
| `ConsumerWidget` | Gives a stateless widget access to `WidgetRef` |
| `ConsumerStatefulWidget` | Gives a stateful widget access to `WidgetRef` |
| `Consumer` | Rebuilds a limited part of the UI when provider state changes |
| `ref.watch()` | Subscribes a widget to provider state |
| `ref.read()` | Reads or modifies provider state for event-driven actions |
