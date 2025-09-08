import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Advanced Card Example',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const AdvancedCardExample(),
    );
  }
}

class AdvancedCardExample extends StatelessWidget {
  const AdvancedCardExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("💚💚Advanced Card Example"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey.shade700,
      ),
      body: SingleChildScrollView(
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image section
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.network(
                  "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              // Text content
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "☘️🌱🪴lorem simply walking outside and getting fresh air can do wonders for your mood and outlook. Often, nature's beauty can take your breath (and words) away.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
