import 'package:flutter/material.dart';
import 'package:travel_app1/core/settings_manager.dart' show AppText;
import '../core/constants.dart';
import '../models/statement_model.dart';
import 'ticket_screen.dart';
import 'food_ticket_screen.dart';
import 'luxury_ticket_screen.dart';

class StatementScreen extends StatefulWidget {
  const StatementScreen({super.key});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends State<StatementScreen> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final iconColor = isDark ? Colors.white70 : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      extendBody: true,
      appBar: AppBar(
        title: Text(
          AppText.get('booking_statements'),
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: iconColor),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            '/home',
            (route) => false,
          ),
        ),
      ),
      body: myBookings.isEmpty
          ? Center(
              child: Text(
                AppText.get('no_bookings'),
                style: TextStyle(color: textColor, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
              itemCount: myBookings.length,
              itemBuilder: (context, index) {
                final booking = myBookings[index];
                return _buildStatementCard(booking, cardColor, textColor);
              },
            ),
      bottomNavigationBar: _buildCustomDockNavBar(context, cardColor, isDark),
    );
  }

  Widget _buildCustomDockNavBar(
    BuildContext context,
    Color cardColor,
    bool isDark,
  ) {
    return Container(
      height: 100,
      alignment: Alignment.bottomCenter,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 75,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: cardColor.withOpacity(isDark ? 0.95 : 1.0),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.home_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/home'),
                ),
                IconButton(
                  icon: const Icon(Icons.search_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(context, '/explore'),
                ),
                const SizedBox(width: 50),
                IconButton(
                  icon: const Icon(Icons.receipt_long_rounded, size: 30),
                  color: AppColors.primary,
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.person_rounded, size: 30),
                  color: Colors.grey[400],
                  onPressed: () => Navigator.pushNamed(
                    context,
                    '/profile',
                  ).then((_) => _refresh()),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 50,
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/explore'),
              child: Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: cardColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(6),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F4F6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.black87,
                    size: 34,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatementCard(
    Statement booking,
    Color cardColor,
    Color textColor,
  ) {
    // Using InkWell + Material for better touch response
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            String t = booking.title.toLowerCase();

            // --- 1. HOTEL / LUXURY CHECK ---
            // Added explicit check for 'lub' to catch 'Lub d'
            if (t.contains('lub') ||
                t.contains('resort') ||
                t.contains('luxury') ||
                t.contains('hotel') ||
                (t.contains('villa') && !t.contains('village'))) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LuxuryTicketScreen(booking: booking),
                ),
              );
            }
            // --- 2. FOOD CHECK ---
            else if (t.contains('amok') ||
                t.contains('rice') ||
                t.contains('food') ||
                t.contains('burger') ||
                t.contains('pizza') ||
                t.contains('noodle') ||
                t.contains('soup') ||
                t.contains('bbq') ||
                t.contains('lok lak') ||
                t.contains('curry') ||
                t.contains('sauce')) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FoodTicketScreen(booking: booking),
                ),
              );
            }
            // --- 3. STANDARD TICKET (Everything Else) ---
            else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TicketScreen(booking: booking),
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        booking.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: textColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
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
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      booking.date,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    Text(
                      booking.amount,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
