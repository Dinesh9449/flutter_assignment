import 'package:flutter_app_assignment/datamodels/repositories/book_repositories.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datamodels/booking_model.dart';

final bookingProvider =
    AsyncNotifierProvider<BookingNotifier, List<BookingModel>>(
      BookingNotifier.new,
    );

class BookingNotifier extends AsyncNotifier<List<BookingModel>> {
  final AppRepository repository = AppRepository();

  List<BookingModel> allBookings = [];

  String selectedStatus = "All";

  String searchText = "";

  @override
  Future<List<BookingModel>> build() async {
    allBookings = await repository.getBookings();
    return allBookings;
  }

  Future<void> refreshBookings() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      allBookings = await repository.getBookings();
      return allBookings;
    });
  }

  void search(String value) {
    searchText = value;
    _applyFilter();
  }

  void filterByStatus(String status) {
    selectedStatus = status;
    _applyFilter();
  }

  void _applyFilter() {
    List<BookingModel> filtered = List.from(allBookings);

    if (selectedStatus != "All") {
      filtered = filtered.where((booking) {
        return booking.status == selectedStatus;
      }).toList();
    }

    if (searchText.isNotEmpty) {
      filtered = filtered.where((booking) {
        return booking.customerName.toLowerCase().contains(
          searchText.toLowerCase(),
        );
      }).toList();
    }

    state = AsyncData(filtered);
  }
}

/*

import 'package:flutter_app_assignment/datamodels/repositories/book_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datamodels/booking_model.dart';
import '../datamodels/repositories/book_repositories.dart';

final bookingProvider =
    AsyncNotifierProvider<BookingNotifier, List<BookingModel>>(
      BookingNotifier.new,
    );

/*
final bookingProvider =
StateNotifierProvider<BookingNotifier, BookingState>(
  (ref) => BookingNotifier(
    AppRepository(),
  ),
);*/

class BookingNotifier extends AsyncNotifier<List<BookingModel>> {
  final AppRepository repository = AppRepository();

  List<BookingModel> allBookings = [];

  @override
  Future<List<BookingModel>> build() async {
    allBookings = await repository.getBookings();
    return allBookings;
  }

  Future<void> refreshBookings() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      allBookings = await repository.getBookings();
      return allBookings;
    });
  }

  void search(String query) {
    final filtered = allBookings.where((booking) {
      return booking.customerName.toLowerCase().contains(query.toLowerCase());
    }).toList();

    state = AsyncData(filtered);
  }

  void filterByStatus(String status) {
    if (status == "All") {
      state = AsyncData(allBookings);
      return;
    }

    final filtered = allBookings.where((booking) {
      return booking.status == status;
    }).toList();

    state = AsyncData(filtered);
  }
}*/
