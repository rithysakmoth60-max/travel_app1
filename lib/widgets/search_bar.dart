import 'package:flutter/material.dart';
import '../core/constants.dart';

class SearchBarWidget extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isFirst;
  final bool hasCounter;

  const SearchBarWidget({
    super.key,
    required this.icon,
    required this.text,
    this.isFirst = false,
    this.hasCounter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: AppColors.textDark),
            ),
          ),
          if (isFirst)
            const Icon(Icons.tune, color: Colors.grey), // Filter icon
          if (hasCounter)
            Row(
              children: const [
                Icon(Icons.remove, size: 20, color: Colors.black),
                SizedBox(width: 12),
                Icon(Icons.add, size: 20, color: Colors.black),
              ],
            ),
        ],
      ),
    );
  }
}
