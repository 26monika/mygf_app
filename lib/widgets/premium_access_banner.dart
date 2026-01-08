import 'package:flutter/material.dart';

class PremiumAccessBanner extends StatelessWidget {
  final VoidCallback onUpgradeTap;

  const PremiumAccessBanner({super.key, required this.onUpgradeTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEC5873)),
      ),
      child: Row(
        children: [
          // PREMIUM LOGO IMAGE
          Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFEC5873),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              "assets/icons/premiumlogo.jpg",
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(width: 12),

          // TEXT
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Premium Access",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Unlock unlimited conversations",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // UPGRADE BUTTON
          GestureDetector(
            onTap: onUpgradeTap,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFEC5873),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Upgrade",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
