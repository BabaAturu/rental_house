import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  final double amount;
  const PaymentScreen({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Total Amount: \$$amount', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Payment integration logic
              },
              child: const Text('Pay Now'),
            ),
          ],
        ),
      ),
    );
  }
}
