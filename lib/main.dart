// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }

// Import the necessary Flutter material design package
import 'package:flutter/material.dart';

// The main entry point of the Flutter app
void main() {
  // runApp() takes a widget and makes it the root of the widget tree
  runApp(const CalculatorApp());
}

// A stateless widget that represents the entire app
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key}); // Constructor with key (required for all widgets)

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides basic app structure (theme, title, home screen, etc.)
    return MaterialApp(
      title: 'Simple Calculator', // Title shown in the app bar and task switcher
      theme: ThemeData(
        primarySwatch: Colors.blue, // Sets the primary color theme
        useMaterial3: true,         // Enables Material Design 3 (newer design system)
      ),
      home: const CalculatorScreen(), // The first screen shown when the app launches
    );
  }
}

// A stateful widget for the calculator screen (because it needs to manage user input and state)
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

// The private state class that holds mutable data (like input values and result)
class _CalculatorScreenState extends State<CalculatorScreen> {
  // Controllers to manage text input in the two number fields
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  
  // Stores the result string to display (e.g., "Result: 10" or error messages)
  String _result = '';
  
  // Tracks the currently selected arithmetic operation (+, -, *, /)
  String _selectedOperation = '+';

  // Function to perform the calculation based on user input
  void _calculate() {
    // Try to parse the text fields into numbers (double to support decimals)
    final num1 = double.tryParse(_num1Controller.text);
    final num2 = double.tryParse(_num2Controller.text);

    // If either input is not a valid number, show an error
    if (num1 == null || num2 == null) {
      setState(() {
        _result = 'Please enter valid numbers';
      });
      return; // Exit early
    }

    double result; // Variable to store the computed result

    // Perform the selected operation using a switch statement
    switch (_selectedOperation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        // Prevent division by zero
        if (num2 == 0) {
          setState(() {
            _result = 'Cannot divide by zero';
          });
          return;
        }
        result = num1 / num2;
        break;
      default:
        result = 0; // Fallback (shouldn't happen with current UI)
    }

    // Update the UI with the result
    setState(() {
      // Display result with formatting (e.g., "Result: 42.0")
      _result = 'Result: $result';
    });
  }

  // Function to clear all inputs and the result
  void _clear() {
    setState(() {
      _num1Controller.clear(); // Clear first number field
      _num2Controller.clear(); // Clear second number field
      _result = '';            // Reset result text
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar at the top of the screen
      appBar: AppBar(
        title: const Text('Simple Calculator'),
      ),
      
      // Main content area with padding
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center children vertically
          children: [
            // First number input field
            TextField(
              controller: _num1Controller,
              keyboardType: TextInputType.number, // Show numeric keyboard
              decoration: const InputDecoration(
                labelText: 'First Number',
                border: OutlineInputBorder(), // Add a border around the field
              ),
            ),
            
            const SizedBox(height: 20), // Vertical spacing

            // Dropdown to select operation (+, -, *, /)
            DropdownButton<String>(
              value: _selectedOperation, // Currently selected operation
              items: ['+', '-', '*', '/'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value), // Display the operator symbol
                );
              }).toList(),
              onChanged: (String? newValue) {
                // When user selects a new operation, update state
                setState(() {
                  _selectedOperation = newValue!; // newValue is non-null due to UI design
                });
              },
            ),
            
            const SizedBox(height: 20), // Vertical spacing

            // Second number input field
            TextField(
              controller: _num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Second Number',
                border: OutlineInputBorder(),
              ),
            ),
            
            const SizedBox(height: 30), // More spacing before buttons

            // Row with two buttons: Calculate and Clear
            Row(
              children: [
                // Calculate button (takes half the width)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calculate, // Trigger calculation
                    child: const Text('Calculate'),
                  ),
                ),
                const SizedBox(width: 10), // Horizontal spacing between buttons
                // Clear button (grey color to distinguish)
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clear,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: const Text('Clear'),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30), // Spacing before result

            // Display the result or error message
            Text(
              _result,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}