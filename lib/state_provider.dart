import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

final counter = StateProvider<int>((ref) => 2);
// using one more to check the rebuild.
final switchState = StateProvider<bool>((ref) => false);

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

// By running this and while we press the increase button then the complete Scaffold will be rebuilt and the print statement will be printed in the console.
// This is because the state of the counter is being watched by the ConsumerState, and when it changes, the build method is called again, causing the entire widget tree to rebuild
// To avoid this, we can use the Consumer widget to only rebuild the part of the widget tree that depends on the counter state.
// This way, only the Text widget that displays the counter value will be rebuilt when the state changes, and the print statement will not be printed in the console.

// class _MyHomePageState extends ConsumerState<MyHomePage> {
//   @override
//   Widget build(BuildContext context) {
//     final hlo = ref.watch(counter);
//     print("hlo: $hlo");
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.title)),
//       body: Center(
//         // implement column top number and button a row with increase and decrease button
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Text('You have pushed the button this many times:'),
//             Text('$hlo', style: Theme.of(context).textTheme.headlineMedium),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     ref.read(counter.notifier).state++;
//                   },
//                   child: const Text('Increase'),
//                 ),
//                 const SizedBox(width: 16),
//                 ElevatedButton(
//                   onPressed: () {
//                     ref.read(counter.notifier).state--;
//                   },
//                   child: const Text('Decrease'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Here we will handel not to rebuild the complete Scaffold when state changes.
class _MyHomePageState extends ConsumerState<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // final hlo = ref.watch(counter);
    print("hlo:");
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        // implement column top number and button a row with increase and decrease button
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('You have pushed the button this many times:'),
            Consumer(
              builder: (context, ref, child) {
                final hlo = ref.watch(counter);
                print("hlo: 2");
                return Text(
                  '$hlo',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),

            // using the switch
            Consumer(
              builder: (context, ref, child) {
                final switchValue = ref.watch(switchState);
                print("hlo: 3");
                return Switch(
                  value: switchValue,
                  onChanged: (value) {
                    ref.read(switchState.notifier).state = value;
                  },
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(counter.notifier).state++;
                  },
                  child: const Text('Increase'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    ref.read(counter.notifier).state--;
                  },
                  child: const Text('Decrease'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
