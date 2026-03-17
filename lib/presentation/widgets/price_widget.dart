import 'package:flutter/material.dart';

class PriceWidget extends StatelessWidget {
  final double price;

  const PriceWidget({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Text(
        "₹${price.toStringAsFixed(0)}",
        key: ValueKey(price),
        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
      ),
    );
  }
}
