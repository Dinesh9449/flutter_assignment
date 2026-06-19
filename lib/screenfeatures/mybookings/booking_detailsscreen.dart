import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/screenfeatures/startrituals/starttrialscreen.dart';

class BookingDetailsScreen extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailsScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Details")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            booking.service,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Text(
            "Status : ${booking.status}",
            style: TextStyle(
              color: booking.status == "Pending" ? Colors.orange : Colors.green,
            ),
          ),

          const SizedBox(height: 20),

          if (booking.status == "Pending")
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StartRitualScreen(booking: booking),
                        ),
                      );
                    },
                    child: const Text("Accept"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Decline"),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 20),

          _sectionTitle("Customer Details"),

          _detailRow("Name", booking.customerName),

          _detailRow("Phone", booking.phone),

          _detailRow("Email", booking.email),

          _detailRow("Location", booking.location),

          const SizedBox(height: 20),

          _sectionTitle("Booking Details"),

          _detailRow("Booking ID", booking.id),

          _detailRow("Date", booking.date),

          _detailRow("Time", booking.time),

          _detailRow("Attendees", booking.attendees.toString()),

          const SizedBox(height: 10),

          Text(booking.specialInstructions),

          const SizedBox(height: 20),

          _sectionTitle("Payment Details"),

          _detailRow("Amount", "₹${booking.amount}"),

          _detailRow("Status", booking.status),

          //  const SizedBox(height: 20),

          //  _sectionTitle("OTP Verification"),

          /*  Text(
                booking.otp,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),*/
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(title)),

          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

/*
class BookingDetailsScreen extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailsScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Customer Details
            SectionCard(
              title: "Customer Details",
              child: Column(
                children: [
                  InfoRow(title: "Name", value: booking.customerName),
                  InfoRow(title: "Phone", value: booking.phone),
                  InfoRow(title: "Email", value: booking.email),
                  InfoRow(title: "Location", value: booking.location),
                ],
              ),
            ),

            /// Booking Information
            SectionCard(
              title: "Booking Information",
              child: Column(
                children: [
                  InfoRow(title: "Booking ID", value: booking.id),
                  InfoRow(title: "Date", value: booking.date),
                  InfoRow(title: "Time", value: booking.time),
                  InfoRow(
                    title: "Attendees",
                    value: booking.attendees.toString(),
                  ),
                ],
              ),
            ),

            /// Service Details
            SectionCard(
              title: "Service Details",
              child: InfoRow(title: "Service", value: booking.service),
            ),

            /// Payment Summary
            SectionCard(
              title: "Payment Summary",
              child: InfoRow(title: "Amount", value: "₹${booking.amount}"),
            ),

            /// Instructions
            SectionCard(
              title: "Special Instructions",
              child: Text(booking.specialInstructions),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                child: const Text("Verify Ritual"),
                onPressed: () {
                  /*  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          VerificationScreen(
                        booking: booking,
                      ),
                    ),
                  );*/
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/
