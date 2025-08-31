import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: IntermediateTextFieldExample(),
  ));
}

class IntermediateTextFieldExample extends StatefulWidget {
  const IntermediateTextFieldExample({super.key});

  @override
  State<IntermediateTextFieldExample> createState() => _IntermediateTextFieldExampleState();
}

class _IntermediateTextFieldExampleState extends State<IntermediateTextFieldExample> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Password Field Example')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: TextField(
            obscureText: _obscureText,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: 'Password',
              hintText: 'Enter your password',
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                onPressed: _toggleVisibility,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
