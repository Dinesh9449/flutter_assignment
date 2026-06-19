import '../../datamodels/booking_model.dart';

class BookingState {
  final List<BookingModel> bookings;
  final String selectedStatus;
  final String searchText;
  final bool isLoading;

  const BookingState({
    this.bookings = const [],
    this.selectedStatus = "All",
    this.searchText = "",
    this.isLoading = false,
  });

  BookingState copyWith({
    List<BookingModel>? bookings,
    String? selectedStatus,
    String? searchText,
    bool? isLoading,
  }) {
    return BookingState(
      bookings: bookings ?? this.bookings,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      searchText: searchText ?? this.searchText,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/*
class BookingState {
  final bool isLoading;
  final String searchText;
  final String selectedStatus;
  final List<BookingModel> bookings;
  final String? error;

  const BookingState({
    this.isLoading = false,
    this.searchText = '',
    this.selectedStatus = 'All',
    this.bookings = const [],
    this.error,
  });

  BookingState copyWith({
    bool? isLoading,
    String? searchText,
    String? selectedStatus,
    List<BookingModel>? bookings,
    String? error,
  }) {
    return BookingState(
      isLoading: isLoading ?? this.isLoading,
      searchText: searchText ?? this.searchText,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      bookings: bookings ?? this.bookings,
      error: error,
    );
  }
}*/
