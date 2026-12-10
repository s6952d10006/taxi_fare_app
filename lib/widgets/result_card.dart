import 'package:flutter/material.dart';

import '../app_colors.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.fare});

  final double fare;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.resultCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'ค่าโดยสารแท็กซี่',
            style: TextStyle(fontSize: 22, color: Color(0xFF424242)),
          ),
          const SizedBox(height: 8),
          Text(
            fare.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w600,
              color: AppColors.price,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'บาท',
            style: TextStyle(fontSize: 22, color: Color(0xFF424242)),
          ),
        ],
      ),
    );
  }
}
