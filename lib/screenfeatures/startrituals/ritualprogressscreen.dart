import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';

class RitualInProgressScreen extends StatelessWidget {
  final BookingModel booking;

  const RitualInProgressScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ritual In Progress")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(Icons.temple_hindu, size: 80, color: Colors.deepPurple),

            const SizedBox(height: 20),

            Text(
              booking.service,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(booking.customerName),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                // Complete Ritual
              },
              child: const Text("COMPLETE RITUAL"),
            ),
          ],
        ),
      ),
    );
  }
}
