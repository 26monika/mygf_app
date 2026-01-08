import 'package:flutter/material.dart';

class RealGirlfriendScreen extends StatelessWidget {
  const RealGirlfriendScreen({super.key});

  static final List<Map<String, String>> realGirls = [
    {"name": "Ananya", "image": "assets/images/girl1.jpg"},
    {"name": "Riya", "image": "assets/images/girl2.jpg"},
    {"name": "Mia", "image": "assets/images/girl3.jpg"},
    {"name": "Neha", "image": "assets/images/girl4.jpg"},
    {"name": "Kavya", "image": "assets/images/girll5.jpg"},
    {"name": "Emily", "image": "assets/images/girl6.jpg"},
    {"name": "Olivia", "image": "assets/images/girl7.jpg"},
    {"name": "Chloe", "image": "assets/images/girl8.jpg"},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Real Girlfriend"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: realGirls.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final girl = realGirls[index];
            return _imageCard(girl["image"]!, girl["name"]!);
          },
        ),
      ),
    );
  }

  Widget _imageCard(String image, String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
