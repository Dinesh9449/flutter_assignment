import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/screenfeatures/startrituals/ritualprogressscreen.dart';

class VerificationScreen extends StatefulWidget {
  final BookingModel booking;

  const VerificationScreen({super.key, required this.booking});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController otpController = TextEditingController();

  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Verification")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const SizedBox(height: 20),

          Center(
            child: Icon(
              Icons.verified_user,
              size: 100,
              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 30),

          Text(
            widget.booking.service,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Text(widget.booking.customerName),

          const SizedBox(height: 30),

          const Text(
            "Enter Verification Code",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: otpController,
            keyboardType: TextInputType.number,

            decoration: InputDecoration(
              hintText: "- - - ",

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 10),

          if (error.isNotEmpty)
            Text(error, style: const TextStyle(color: Colors.red)),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 50,

            child: ElevatedButton(
              onPressed: () {
                if (otpController.text == widget.booking.otp) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          RitualInProgressScreen(booking: widget.booking),
                      // RitualStartedScreen(booking: widget.booking),
                    ),
                  );
                } else {
                  setState(() {
                    error = "Invalid Verification Code";
                  });
                }
              },

              child: const Text("VERIFY & START RITUAL"),
            ),
          ),
        ],
      ),
    );
  }
}
