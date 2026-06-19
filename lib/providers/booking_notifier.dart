import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/datamodels/repositories/book_repositories.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
}
