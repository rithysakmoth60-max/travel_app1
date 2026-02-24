import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'core/settings_manager.dart'; // <--- Import the new manager

// Screens
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/food_list_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/statement_screen.dart';
import 'screens/signup_screen.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Listen to Theme Changes
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: SettingsManager.themeMode,
      builder: (context, currentThemeMode, _) {
        // 2. Listen to Language Changes (to rebuild app on switch)
        return ValueListenableBuilder<Locale>(
          valueListenable: SettingsManager.locale,
          builder: (context, currentLocale, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Cambodia Tourism',

              // --- THEME SETUP ---
              themeMode: currentThemeMode,
              theme: AppTheme.lightTheme, // Your existing Light Theme
              darkTheme: ThemeData.dark().copyWith(
                // Custom Dark Theme
                scaffoldBackgroundColor: const Color(0xFF121212),
                primaryColor: Colors.blueAccent,
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xFF1E1E1E),
                  foregroundColor: Colors.white,
                ),
                cardColor: const Color(0xFF1E1E1E),
                textTheme: const TextTheme(
                  bodyLarge: TextStyle(color: Colors.white),
                  bodyMedium: TextStyle(color: Colors.white70),
                ),
              ),

              locale: currentLocale,

              initialRoute: '/',
              routes: {
                '/': (context) => const SplashScreen(),
                '/onboarding': (context) => const OnboardingScreen(),
                '/login': (context) => const LoginScreen(),
                '/signup': (context) => const SignupScreen(),
                '/home': (context) => const HomeScreen(),
                '/payment': (context) => const PaymentScreen(),
                '/food_list': (context) => const FoodListScreen(),
                '/profile': (context) => const ProfileScreen(),
                '/edit_profile': (context) => const EditProfileScreen(),
                '/notifications': (context) => const NotificationsScreen(),
                '/explore': (context) => const ExploreScreen(),
                '/statement': (context) => const StatementScreen(),
              },
            );
          },
        );
      },
    );
  }
}
