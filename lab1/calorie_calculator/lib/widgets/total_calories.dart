import 'package:flutter/material.dart';

class TotalCalories extends StatelessWidget {
  final int total;

  const TotalCalories({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Total calorii: $total",
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
