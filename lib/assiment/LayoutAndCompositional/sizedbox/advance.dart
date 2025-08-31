import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdvancedSizedBoxExample(),
    );
  }
}
class AdvancedSizedBoxExample extends StatelessWidget {
  const AdvancedSizedBoxExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Spacing')),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          bool isWide = constraints.maxWidth > 600;
          return Center(
            child: isWide
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildContentPanel(),
                      const SizedBox(width: 40), // Space between panels
                      _buildDetailsPanel(),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildContentPanel(),
                      const SizedBox(height: 40), // Space between panels
                      _buildDetailsPanel(),
                    ],
                  ),
          );
        },
      ),
    );
  }

  Widget _buildContentPanel() {
    return Container(
      width: 250,
      height: 250,
      color: Colors.blue,
      alignment: Alignment.center,
      child: const Text('Content Panel', style: TextStyle(color: Colors.white)),
    );
  }

  Widget _buildDetailsPanel() {
    return Container(
      width: 250,
      height: 250,
      color: Colors.green,
      alignment: Alignment.center,
      child: const Text('Details Panel', style: TextStyle(color: Colors.white)),
    );
  }
}
