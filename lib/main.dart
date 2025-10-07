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
      title: "My Love",
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "I Love You My Love ❤️",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // backgroundColor: Colors.white70,
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal, // ✅ Horizontal scroll
        child: Center(
          child: Row(
            children: [
              loveCard(context, "assets/images/mylove.jpeg", "I Love You Gilen", "Forever my heart ❤️"),
              loveCard(context, "assets/images/mylove2.jpeg", "My Forever", "You complete me 💕"),
              loveCard(context, "assets/images/mylove3.jpeg", "Always With You", "No matter what 💖"),
            ],
          ),
        )
      ),
    );
  }

  /// 💌 Updated loveCard: full width with context
  Widget loveCard(BuildContext context, String image, String title, String subtitle) {
    return Card(
      elevation: 9,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.all(16),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9, // ✅ almost full screen width
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              image,
              width: double.infinity,
              height: 450,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
