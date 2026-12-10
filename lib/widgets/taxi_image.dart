import 'package:flutter/material.dart';

class TaxiImage extends StatelessWidget {
  const TaxiImage({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/taxi.png',
      width: width,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(
        Icons.local_taxi,
        size: width * 0.6,
        color: const Color(0xFFFFC107),
      ),
    );
  }
}
