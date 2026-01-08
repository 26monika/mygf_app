import 'package:flutter/material.dart';

import 'screens/age_verification_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/user_info_screen.dart';
import 'screens/experience_screen.dart';
import 'screens/home_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/chats_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My GirlFriend App',
      theme: ThemeData(
        primaryColor: const Color(0xFFE91E63),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const AgeVerificationScreen(),
      routes: {
        '/age': (context) => const AgeVerificationScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/details': (context) => const DetailsScreen(),
        '/experience': (context) => const ChooseExperienceScreen(),
        '/home': (context) => HomeScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/chats': (context) => const ChatsScreen(),
      },
    );
  }
}
