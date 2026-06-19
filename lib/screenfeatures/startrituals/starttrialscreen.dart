import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/screenfeatures/startrituals/verificationscreen.dart';

class StartRitualScreen extends StatelessWidget {
  final BookingModel booking;

  const StartRitualScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Start Ritual")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  booking.service,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  booking.customerName,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// CUSTOMER DETAILS
          const Text(
            "Customer Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _row("Name", booking.customerName),

                  _row("Phone", booking.phone),

                  _row("Location", booking.location),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// BOOKING DETAILS
          const Text(
            "Booking Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _row("Booking ID", booking.id),

                  _row("Date", booking.date),

                  _row("Time", booking.time),

                  _row("Attendees", booking.attendees.toString()),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          SizedBox(
            width: double.infinity,

            height: 50,

            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VerificationScreen(booking: booking),
                    /*    RitualInProgressScreen(
                        booking:
                            booking,
                      ),*/
                  ),
                );
              },

              child: const Text("START RITUAL"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(title)),

          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
