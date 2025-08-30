import 'package:flutter/material.dart';

// Main entry point for the app.
void main() {
  runApp(const MainApp());
}

// Main app class -> all the logic is in the state.
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

// This is the state of the app.
class _MainAppState extends State<MainApp> {
  // We use the controller to get the value from the text field.
  final TextEditingController _valueController = TextEditingController();

  // Base unit is meter -> conversions make it easy.
  final Map<String, double> _lengthUnitToMetersFactor = const <String, double>{
    'millimeters': 0.001,
    'centimeters': 0.01,
    'meters': 1.0,
    'kilometers': 1000.0,
    'inches': 0.0254,
    'feet': 0.3048,
    'yards': 0.9144,
    'miles': 1609.344,
  };

  // Store the fromUnit and toUnit
  String _fromUnit = 'meters';
  String _toUnit = 'feet';
  String? _resultText;

  // All the possible units -> matches the map.
  final List<String> _unitNames = const [
    'millimeters',
    'centimeters',
    'meters',
    'kilometers',
    'inches',
    'feet',
    'yards',
    'miles',
  ];

  // Clean up controller
  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  // Here we perform the conversion.
  void _performConversion() {
    final raw = _valueController.text.trim(); // Get the text value
    final parsedValue = double.tryParse(raw); // Parse it to double
    if (parsedValue == null || parsedValue < 0) {
      setState(() {
        _resultText = 'Enter a valid number';
      });
      return;
    }

    // Convert the value to meters.
    final valueInMeters = parsedValue * _lengthUnitToMetersFactor[_fromUnit]!;
    // And then to the target unit
    final converted = valueInMeters / _lengthUnitToMetersFactor[_toUnit]!;

    // Update UI
    setState(() {
      _resultText =
          '${parsedValue.toStringAsFixed(1)} $_fromUnit are ${converted.toStringAsFixed(3)} $_toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // MaterialApp is the root of the app.
      home: Scaffold(
        appBar: AppBar(title: const Text('Measures Converter')),
        body: Padding(
          // Padding around the content.
          padding: const EdgeInsets.all(16),
          child: Column(
            // Layout the widgets in a column.
            children: <Widget>[
              const Text('Value', textAlign: TextAlign.center),
              TextField(controller: _valueController), // The value to convert.
              const Text('From', textAlign: TextAlign.center),
              DropdownButton<String>(
                // DropdownButton is a widget that allows the user to select an item from a list.
                value: _fromUnit, // Here it is the from unit.
                isExpanded:
                    true, // The dropdown is expanded to the width of the screen.
                items:
                    _unitNames // The list of units.
                        .map(
                          (name) =>
                              DropdownMenuItem(value: name, child: Text(name)),
                        )
                        .toList(),
                onChanged: (value) {
                  // The function that is called when the user selects an item.
                  if (value != null)
                    setState(() => _fromUnit = value); // Update the from unit.
                },
              ),
              const Text('To', textAlign: TextAlign.center),
              DropdownButton<String>(
                // DropdownButton is a widget that allows the user to select an item from a list.
                value: _toUnit, // Here it is the to unit.
                isExpanded:
                    true, // The dropdown is expanded to the width of the screen.
                items:
                    _unitNames // The list of units.
                        .map(
                          (name) =>
                              DropdownMenuItem(value: name, child: Text(name)),
                        )
                        .toList(),
                onChanged: (value) {
                  // The function that is called when the user selects an item.
                  if (value != null)
                    setState(() => _toUnit = value); // Update the to unit.
                },
              ),
              ElevatedButton(
                // ElevatedButton is a widget that displays a button with a label.
                onPressed:
                    _performConversion, // The function that is called when the user presses the button.
                child: const Text('Convert'), // The label of the button.
              ),
              if (_resultText != null) // If there is a result, display it.
                Text(_resultText!, textAlign: TextAlign.center), // Text widget.
            ],
          ),
        ),
      ),
    );
  }
}
