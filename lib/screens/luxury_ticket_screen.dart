import 'package:flutter/material.dart';
import '../models/statement_model.dart';

class LuxuryTicketScreen extends StatelessWidget {
  final Statement booking;
  final int quantity;

  const LuxuryTicketScreen({
    super.key,
    required this.booking,
    this.quantity = 1,
  });

  // --- HELPER: Get Image ---
  String _getLuxuryImage(String title) {
    String t = title.toLowerCase();
    if (t.contains("tanei")) return 'lib/assets/hotel1.jpeg';
    if (t.contains("royal") || t.contains("crown")) {
      return 'lib/assets/hotel2.jpeg';
    }
    if (t.contains("prana")) return 'lib/assets/hotel3.jpeg';
    if (t.contains("lub")) return 'lib/assets/hotel5.jpeg'; // Lub d Image

    return 'lib/assets/hotel4.jpeg';
  }

  @override
  Widget build(BuildContext context) {
    final String imagePath = _getLuxuryImage(booking.title);

    // --- DYNAMIC LABEL ---
    String labelText = "Hotel";
    if (booking.title.toLowerCase().contains("resort")) {
      labelText = "Resort";
    }

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "Premium Pass",
          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
        ),
      ),
      // --- FIX: Added SingleChildScrollView + Center to prevent overflow ---
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // --- GOLD HEADER ---
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.star, color: Colors.black, size: 30),
                      SizedBox(height: 4),
                      Text(
                        "VIP RESERVATION",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // --- DYNAMIC IMAGE ---
                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                          image: DecorationImage(
                            image: AssetImage(imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // --- DETAILS ---
                      _buildLuxuryRow(
                        labelText,
                        booking.title,
                      ), // Dynamic Label
                      const SizedBox(height: 16),
                      _buildLuxuryRow("Check-in", booking.date),
                      const SizedBox(height: 16),
                      _buildLuxuryRow("Guests", "$quantity Person(s)"),
                      const SizedBox(height: 16),
                      _buildLuxuryRow(
                        "Total Paid",
                        booking.amount,
                        isGold: true,
                      ),

                      const SizedBox(height: 30),
                      const Divider(color: Colors.amber),
                      const SizedBox(height: 20),

                      // --- QR CODE ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.qr_code_scanner,
                            size: 60,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Scan for",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "VIP ACCESS",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLuxuryRow(String label, String value, {bool isGold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            letterSpacing: 1,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isGold ? const Color(0xFFB8860B) : Colors.black,
          ),
        ),
      ],
    );
  }
}
