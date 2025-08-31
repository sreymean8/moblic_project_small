import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: IntermediateAppBarExample(),
  ));
}

class IntermediateAppBarExample extends StatelessWidget {
  const IntermediateAppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Open drawer or other action
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Menu tapped')),
            );
          },
        ),
        title: const Text('Dashboard'),
        centerTitle: true,
        backgroundColor: Colors.green,
        elevation: 10.0,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search tapped')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('More options tapped')),
              );
            },
          ),
        ],
      ),
      body: const Center(child: Text('Dashboard Content')),
    );
  }
}
