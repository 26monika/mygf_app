import 'package:flutter/material.dart';

class OnlineGirlFriendHome extends StatelessWidget {
  const OnlineGirlFriendHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Girlfriend",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: const Center(
        child: Text(
          "My Girlfriend Home Screen",
          style: TextStyle(fontSize: 18, color: Colors.black),
        ),
      ),
    );
  }
}
