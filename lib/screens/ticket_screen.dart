import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/statement_model.dart';

class TicketScreen extends StatelessWidget {
  final Statement booking;
  final int quantity;

  const TicketScreen({super.key, required this.booking, this.quantity = 1});

  // --- 2. HELPER: Get Image based on Title ---
  String _getPlanImage(String title) {
    String t = title.toLowerCase();

    // *** 1. ADDED BAYON CHECK ***
    // Ensure 'lib/assets/travel3.jpeg' is your Bayon (Faces) image
    if (t.contains("bayon")) {
      return 'lib/assets/travel5.jpeg';
    }
    if (t.contains("ta prohm")) {
      return 'lib/assets/travel3.jpeg';
    }

    if (t.contains("angkor")) return 'lib/assets/travel8.jpeg';
    if (t.contains("kulen")) return 'lib/assets/travel22.jpeg';

    if (t.contains("floating") || t.contains("village")) {
      return 'lib/assets/travel21.jpeg';
    }

    if (t.contains("bike")) return 'lib/assets/travel8.jpeg';

    // Pub Street / Food Tour check
    if (t.contains("pub") || t.contains("food tour") || t.contains("street")) {
      return 'lib/assets/travel20.jpeg';
    }

    return 'lib/assets/travel2.jpeg'; // Fallback
  }

  @override
  Widget build(BuildContext context) {
    // --- LOGIC: DETERMINE TEXT & ICON BASED ON STATUS ---
    bool isCancelled = booking.status.toLowerCase().contains("cancel");
    String headerText = isCancelled ? "Booking Cancelled" : "Booking Confirmed";
    IconData headerIcon = isCancelled ? Icons.cancel : Icons.check_circle;
    Color themeColor = booking.statusColor;

    // Get dynamic image
    String imagePath = _getPlanImage(booking.title);

    return Scaffold(
      backgroundColor: themeColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "E-Ticket",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // --- DYNAMIC HEADER ---
                Icon(headerIcon, color: themeColor, size: 40),
                const SizedBox(height: 10),
                Text(
                  headerText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  isCancelled
                      ? "This booking is no longer active"
                      : "Show this ticket at the reception",
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 20),

                // --- DYNAMIC IMAGE ---
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(imagePath), // Will now show Bayon image
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // --- DETAILS ---
                _buildTicketRow("Place", booking.title),
                const SizedBox(height: 12),
                _buildTicketRow("Date", booking.date),
                const SizedBox(height: 12),

                // --- QUANTITY ROW ---
                _buildTicketRow("Quantity", "$quantity Person(s)"),

                const SizedBox(height: 12),
                _buildTicketRow(
                  "Price Paid",
                  booking.amount,
                  isBold: true,
                  customColor: themeColor,
                ),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Status", style: TextStyle(color: Colors.grey)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: themeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        booking.status,
                        style: TextStyle(
                          color: themeColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // --- DIVIDER ---
                const Divider(thickness: 1, color: Colors.grey),

                const SizedBox(height: 16),

                // --- QR CODE ---
                Opacity(
                  opacity: isCancelled ? 0.3 : 1.0,
                  child: Column(
                    children: const [
                      Icon(Icons.qr_code_2, size: 70, color: Colors.black),
                      SizedBox(height: 8),
                      Text("Scan Code", style: TextStyle(fontSize: 12)),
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

  Widget _buildTicketRow(
    String label,
    String value, {
    bool isBold = false,
    Color? customColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(label, style: const TextStyle(color: Colors.grey)),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isBold ? 18 : 16,
              color: customColor ?? (isBold ? AppColors.primary : Colors.black),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
