import 'package:flutter/material.dart';
void main() {
  runApp( MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Intermediate ListView Example')),
      body: IntermediateListViewExample(),
    ),
  ));
}
class IntermediateListViewExample extends StatelessWidget {
  const IntermediateListViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List<String>.generate(20, (i) => 'Item ${i + 1}');

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
          title: Text(items[index]),
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
    );
  }
}
