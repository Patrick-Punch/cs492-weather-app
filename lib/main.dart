import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Assignment 1-2 TODOs:
// Change the title of the application and the title of the home page to CS492
// Change the seed color to something appealing
// Instead of floating action button, use an elevated button
// Extract your button widget so you can use it multiple times
// Wrap the button in a Row, so you can add more buttons
// Add more buttons for decrementing the counter and doubling the counter.
// Create functions to handle those changes

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CS492',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF266598)),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'CS492'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _doubleCounter() {
    setState(() {
      _counter *= 2;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CounterButton(counterFunction: _incrementCounter),
                ElevatedButton(
                  onPressed: _incrementCounter, child: const Text("+")), // ElevatedButton
                ElevatedButton(
                    onPressed: _decrementCounter, child: const Text("-")),
                ElevatedButton(
                    onPressed: _doubleCounter, child: const Text("x2")),
                ElevatedButton(
                    onPressed: _resetCounter, child: const Text("Reset")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class CounterButton extends StatelessWidget {
  const CounterButton({
    super.key,
    required this.counterFunction
  });

  final VoidCallback counterFunction;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: counterFunction, child: const Text("+"));
  }
}
