import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/datamodels/homemodel.dart';

class AppRepository {
  Future<Map<String, dynamic>> getData() async {
    final response = await rootBundle.loadString(
      'assets/jsondata/booking.json',
    );

    return jsonDecode(response);
  }

  Future<HomeModel> getDashboard() async {
    final data = await getData();

    return HomeModel.fromJson(data["dashboard"]);
  }

  Future<List<BookingModel>> getBookings() async {
    final data = await getData();

    final bookings = data["bookings"] as List;

    return bookings.map((e) => BookingModel.fromJson(e)).toList();
  }
}

/*
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';

class BookingRepository {
  Future<List<BookingModel>> getBookings() async {
    final jsonString = await rootBundle.loadString(
      'assets/jsondata/booking.json',
    );

    final jsonData = json.decode(jsonString);

    final bookings = jsonData['bookings'] as List;

    return bookings.map((e) => BookingModel.fromJson(e)).toList();
  }
}
*/
