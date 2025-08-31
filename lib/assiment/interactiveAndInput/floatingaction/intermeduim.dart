import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: IntermediateFabExample(),
    debugShowCheckedModeBanner: false,
  ));
}
class IntermediateFabExample extends StatelessWidget {
  const IntermediateFabExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extended FAB')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Add to Cart'),
        backgroundColor: Colors.orangeAccent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
      ),
    );
  }
}
