import 'package:flutter_app_assignment/datamodels/repositories/book_repositories.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../datamodels/homemodel.dart';
import '../../datamodels/booking_model.dart';

final appRepositoryProvider = Provider<AppRepository>((ref) {
  return AppRepository();
});

final homeProvider = FutureProvider<HomeModel>((ref) async {
  final repository = ref.read(appRepositoryProvider);

  return repository.getDashboard();
});

final bookingsProvider = FutureProvider<List<BookingModel>>((ref) async {
  final repository = ref.read(appRepositoryProvider);

  return repository.getBookings();
});
