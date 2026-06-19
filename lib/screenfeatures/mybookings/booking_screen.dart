import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/booking_provider.dart';
import 'package:intl/intl.dart';

class BookingsScreen extends ConsumerWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsAsync = ref.watch(bookingProvider);
    //  final notifier = ref.read(bookingProvider.notifier);

    bookingsAsync.when(
      data: (bookings) {
        return ListView.builder(
          itemCount: bookings.length,
          itemBuilder: (context, index) {
            return Text(bookings[index].customerName);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) {
        return Center(child: Text(error.toString()));
      },
    );

    String formatBookingDate(String date, String time) {
      final parsedDate = DateTime.parse(date);

      final formattedDate = DateFormat('dd MMMM yyyy').format(parsedDate);

      return '$formattedDate • $time';
    }

    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),
      //  appBar: AppBar(title: const Text("My Bookings")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          _chip(ref, "All"),
                          _chip(ref, "Pending"),
                          _chip(ref, "Confirmed"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),

                    Expanded(
                      child: bookingsAsync.when(
                        data: (bookings) {
                          if (bookings.isEmpty) {
                            return const Center(
                              child: Text("No Bookings Found"),
                            );
                          }

                          return ListView.builder(
                            itemCount: bookings.length,

                            itemBuilder: (context, index) {
                              final booking = bookings[index];

                              return Card(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 6,
                                ),

                                child: ListTile(
                                  leading: CircleAvatar(
                                    child: Text(booking.customerName[0]),
                                  ),

                                  title: Text(booking.customerName),

                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(booking.service),

                                      Text(
                                        formatBookingDate(
                                          booking.date,
                                          booking.time,
                                        ),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),

                                      // Text(booking.date),
                                    ],
                                  ),

                                  trailing: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text("₹${booking.amount}"),

                                      Text(
                                        booking.status,
                                        style: TextStyle(
                                          color: booking.status == "Pending"
                                              ? Colors.orange
                                              : Colors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },

                        loading: () =>
                            const Center(child: CircularProgressIndicator()),

                        error: (error, stack) {
                          return Center(child: Text(error.toString()));
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(WidgetRef ref, String status) {
    final notifier = ref.read(bookingProvider.notifier);

    final selected = notifier.selectedStatus == status;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(status),

        selected: selected,

        onSelected: (_) {
          notifier.filterByStatus(status);
        },
      ),
    );
  }
}

 /* Widget _chip(WidgetRef ref, String status) {
    final state = ref.watch(bookingProvider);
    final selected = state.selectedStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(status),
        selected: selected,
        onSelected: (_) {
          ref.read(bookingProvider.notifier).changeStatus(status);
        },
      ),
    );
  }*/

