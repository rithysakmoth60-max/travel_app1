import 'package:flutter/material.dart';

class Statement {
  final String title;
  final String date;
  final String amount;
  final String status;
  final Color statusColor;

  Statement({
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.statusColor,
  });
}

// --- GLOBAL DATABASE (Simulated) ---
// This list holds all your bookings.
List<Statement> myBookings = [
  // Example of an old pending booking
  Statement(
    title: "Angkor Wat Tour",
    date: "10 Aug 2026",
    amount: "\$150.00",
    status: "PENDING",
    statusColor: Colors.orange,
  ),
];
