import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/statement_model.dart';

class FoodTicketScreen extends StatelessWidget {
  final Statement booking;
  final int quantity; // Added Quantity

  const FoodTicketScreen({
    super.key,
    required this.booking,
    this.quantity = 1, // Default to 1 pack if not provided
  });

  String _getFoodImage(String title) {
    String t = title.toLowerCase();

    if (t.contains("bbq")) return 'lib/assets/food9.jpeg';
    if (t.contains("lok lak") || t.contains("beef")) {
      return 'lib/assets/food10.jpeg';
    }
    if (t.contains("nom banh chok") || t.contains("noodle")) {
      return 'lib/assets/food7.jpeg';
    }
    if (t.contains("ah-mork") || t.contains("amok")) {
      return 'lib/assets/food2.jpeg';
    }
    if (t.contains("kuy teav") || t.contains("amok")) {
      return 'lib/assets/food8.jpeg';
    }
    if (t.contains("bok") || t.contains("sauce")) {
      return 'lib/assets/food4.jpeg';
    }

    return 'lib/assets/food1.jpeg'; // Default Fallback
  }

  @override
  Widget build(BuildContext context) {
    final String imagePath = _getFoodImage(booking.title);

    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "Food Voucher",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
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
                // --- TICKET HEADER ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.restaurant_menu, color: Colors.orange, size: 28),
                    SizedBox(width: 10),
                    Text(
                      "Order Confirmed",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  "Present this to the restaurant staff",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 24),

                // --- FOOD IMAGE (Dynamic) ---
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    imagePath, // Uses correct image now (BBQ, Lok Lak, etc.)
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 24),

                // --- DETAILS ---
                _buildTicketRow(
                  "Item Name",
                  booking.title.replaceAll(" (Food)", ""),
                ), // Clean name
                const SizedBox(height: 16),
                _buildTicketRow("Date", booking.date),
                const SizedBox(height: 16),

                // --- 3. ADDED PACK QUANTITY ROW ---
                _buildTicketRow("Quantity", "$quantity Packs"),

                const SizedBox(height: 16),
                _buildTicketRow("Total Price", booking.amount, isBold: true),
                const SizedBox(height: 16),

                // Status Row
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
                        color: booking.statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        booking.status,
                        style: TextStyle(
                          color: booking.statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // --- DIVIDER ---
                const Divider(thickness: 1, color: Colors.grey),

                const SizedBox(height: 20),

                // --- QR CODE ---
                const Icon(Icons.qr_code_2, size: 80, color: Colors.black),
                const SizedBox(height: 8),
                const Text(
                  "Order #12345",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTicketRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: isBold ? 18 : 16,
            color: isBold ? Colors.orange : Colors.black,
          ),
        ),
      ],
    );
  }
}
