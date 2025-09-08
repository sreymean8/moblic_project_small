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
      title: 'ListView Cards',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const CardListExample(),
    );
  }
}

class CardListExample extends StatelessWidget {
  const CardListExample({super.key});

  // Dummy data for 5 cards
  final List<Map<String, String>> cardData = const [
    {
      "image": "https://i.pinimg.com/1200x/24/2a/dd/242add33ea4f4339a4c573e9e8360e26.jpg",
      "text": "Namaste India Restaurant BKK Accepts Takeaway ",
      "para":"Our dishes are prepared fresh every morning using the finest ingredients..."
    },
    {
      "image": "https://i.pinimg.com/1200x/c5/06/e7/c506e7178d1714867f8519ed8749a44e.jpg",
      "text": "/ Take Out and Home Delivery in Phnom Penh. Daily Lunch And Dinner Specials! ",
      "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
    {
      "image": "https://i.pinimg.com/736x/04/da/14/04da146405aaedce239dc9447e887798.jpg",
      "text": "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
      "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
    {
      "image": "https://i.pinimg.com/1200x/55/3d/ff/553dff7f6c52295a26c80f43842d5976.jpg",
      "text": "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
      "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
    {
      "image": "https://sokkhak-river.com/wp-content/uploads/2024/11/7.jpg",
      "text": "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
      "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://st4.depositphotos.com/7156934/22382/i/450/depositphotos_223827576-stock-photo-beef-soup-vegetables-bowl-traditional.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/736x/e2/bd/72/e2bd72347a89827c5e23df95799cab06.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/1200x/1e/f6/6e/1ef66e739b63919724e516b162da990f.jpg",
      "text":
        "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
        "para":"Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/736x/fd/1b/db/fd1bdbf0694f43c38dc7b51dd701870b.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para":"Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/1200x/e2/60/7a/e2607ada612cfe7f5ba4f8117923c844.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
      "para":"Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/1200x/59/30/c6/5930c6012710cabb6d0809b4e4183830.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/736x/62/e0/b7/62e0b77e63f02ba568857dfe85451c0a.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/1200x/09/7f/70/097f70b3ba132379e66bdc5f2ac8d841.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/736x/09/5c/c8/095cc8b09341122c69754812c39636a2.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
          "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
     {
      "image":
          "https://i.pinimg.com/736x/42/d6/a8/42d6a8928f8bd852dcd4f70adbfbb09a.jpg",
      "text":
          "Set Yourself Up For The Day With Our Delicious Meal. Check Our Menu.",
      "para": "Our dishes are prepared fresh every morning using the finest ingredients..."
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView with 25 Cards"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 234, 184, 153),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cardData.length,
        itemBuilder: (context, index) {
          final data = cardData[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: buildCard(data["image"]!, data["text"]!, data["para"]!),
          );
        },
      ),
    );
  }

  Widget buildCard(String imageUrl, String text, String para) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Color.fromARGB(221, 179, 61, 14),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
           Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              para,
              style: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(221, 19, 17, 17),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
