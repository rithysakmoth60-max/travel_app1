import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0084FF); // The Main Blue
  static const Color teal = Color(0xFF00CEA6); // The "Book Now" Green/Teal
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF999999);
  static const Color background = Color(0xFFF2F5FA);

  static Color? get amber => null; // Light Grey Background
}

// Standard spacing and border radius to match iPhone design
const double kPadding = 24.0;
final BorderRadius kRadius = BorderRadius.circular(16.0);
final BorderRadius kBottomSheetRadius = BorderRadius.vertical(
  top: Radius.circular(30),
);
