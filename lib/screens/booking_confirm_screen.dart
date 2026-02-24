import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/hotel_model.dart';
import '../models/statement_model.dart';

class BookingConfirmScreen extends StatefulWidget {
  final Hotel hotel;

  const BookingConfirmScreen({super.key, required this.hotel});

  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  int _nights = 1;
  String _selectedMethod = "Credit Card";

  // --- 1. DEFINED GREEN THEME COLOR ---
  final Color _themeColor = const Color(0xFF00C853);

  // Dynamic calculations
  double get _totalPrice => widget.hotel.price * _nights.toDouble();
  double get _tax => _totalPrice * 0.10;
  double get _grandTotal => _totalPrice + _tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5FA),
      appBar: AppBar(
        title: const Text("Confirm Booking"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. HOTEL SUMMARY CARD ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      widget.hotel.imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.hotel.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.hotel.location,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: Colors.amber,
                            ),
                            Text(
                              " ${widget.hotel.rating}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- 2. LENGTH OF STAY ---
            const Text(
              "Length of Stay",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Nights"),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_nights > 1) setState(() => _nights--);
                        },
                        icon: const Icon(
                          Icons.remove_circle_outline,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        "$_nights",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _nights++),
                        icon: Icon(
                          Icons.add_circle_outline,
                          color: _themeColor, // Updated to Green
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- 3. PAYMENT METHOD ---
            const Text(
              "Payment Method",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),

            _buildPaymentOption("Credit Card", Icons.credit_card),
            _buildPaymentOption("ABA Pay", Icons.qr_code),
            _buildPaymentOption("Pay at Hotel", Icons.store),

            const SizedBox(height: 24),

            // --- 4. PRICE DETAILS ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildPriceRow(
                    "Room Price",
                    "\$${_totalPrice.toStringAsFixed(2)}",
                  ),
                  const SizedBox(height: 12),
                  _buildPriceRow("Tax (10%)", "\$${_tax.toStringAsFixed(2)}"),
                  const Divider(height: 30),
                  _buildPriceRow(
                    "Total",
                    "\$${_grandTotal.toStringAsFixed(2)}",
                    isTotal: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // --- BOTTOM BAR ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            // --- 2. FIXED BUTTON STYLE (Green & White) ---
            style: ElevatedButton.styleFrom(
              backgroundColor: _themeColor, // Green Background
              foregroundColor: Colors.white, // White Text
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            onPressed: () {
              // 1. Determine Status based on Method
              String status = "Paid";
              Color statusColor = Colors.green;

              if (_selectedMethod == "Pay at Hotel") {
                status = "Unpaid";
                statusColor = Colors.orange;
              } else if (_selectedMethod == "ABA Pay") {
                status = "Paid (ABA)";
                statusColor = Colors.blue;
              }

              // 2. Add to Statements History
              myBookings.insert(
                0,
                Statement(
                  title: widget.hotel.title,
                  date: "Feb 16, 2026",
                  amount: "-\$${_grandTotal.toStringAsFixed(2)}",
                  status: status,
                  statusColor: statusColor,
                ),
              );

              // 3. Navigate to Statement Screen
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/statement',
                (route) => false,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Booking Successful!"),
                  backgroundColor: _themeColor,
                ),
              );
            },
            child: const Text(
              "Confirm & Pay",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String name, IconData icon) {
    bool isSelected = _selectedMethod == name;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = name),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: _themeColor, width: 2) // Green Border
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? _themeColor : Colors.grey),
            const SizedBox(width: 16),
            Text(
              name,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(Icons.check_circle, color: _themeColor), // Green Check
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? Colors.black : Colors.grey,
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: isTotal ? _themeColor : Colors.black, // Total is Green
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
