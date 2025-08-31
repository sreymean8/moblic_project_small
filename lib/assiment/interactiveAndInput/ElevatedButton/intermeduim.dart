import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: IntermediateElevatedButtonExample(),
      ),
    ),
  );
}

class IntermediateElevatedButtonExample extends StatelessWidget {
  const IntermediateElevatedButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton.icon(
        icon: const Icon(Icons.save),
        label: const Text('Save Changes'),
        onPressed: () {
          debugPrint("Save button pressed");
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigo, // Button background color
          foregroundColor: Colors.white, // Text and icon color
          elevation: 5, // Shadow elevation
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Rounded corners
          ),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        ),
      ),
    );
  }
}
