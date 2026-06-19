class BookingModel {
  final String id;
  final String customerName;
  final String phone;
  final String email;
  final String location;
  final String service;
  final String date;
  final String time;
  final int attendees;
  final double amount;
  final String status;
  final String specialInstructions;
  final String otp;

  BookingModel({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.email,
    required this.location,
    required this.service,
    required this.date,
    required this.time,
    required this.attendees,
    required this.amount,
    required this.status,
    required this.specialInstructions,
    required this.otp,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      customerName: json['customerName'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      location: json['location'] ?? '',
      service: json['service'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      attendees: json['attendees'] ?? 0,
      amount: (json['amount'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      specialInstructions: json['specialInstructions'] ?? '',
      otp: json['otp'] ?? '',
    );
  }
}
