import 'dart:async';
import 'package:flutter/material.dart';
import '../core/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to Onboarding after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary, // Blue background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- UPDATED: CAMBODIA LOGO ---
            Container(
              width: 120, // Slightly larger for better visibility
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(
                  16.0,
                ), // Padding inside the circle
                child: ClipOval(
                  // Use your asset here. Ensure 'lib/assets/cambodia_icon.png' exists.
                  // If you don't have an icon yet, this safely falls back to an error icon.
                  child: Image.asset(
                    'lib/assets/cambodia_flag.png', // <--- REPLACE with your asset name
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback if image is missing
                      return const Icon(
                        Icons.temple_buddhist, // Temple icon as a good fallback
                        size: 60,
                        color: AppColors.primary,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // "CamBodia Tourism" Text
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: "CamBodia ",
                    style: TextStyle(
                      fontSize: 32, // Increased size
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF5252), // Reddish color
                      letterSpacing: 1.2,
                    ),
                  ),
                  TextSpan(
                    text: "Tourism",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF5252),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Subtitle
            const Text(
              "Find Your Perfect Stay, Anytime, Anywhere",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
