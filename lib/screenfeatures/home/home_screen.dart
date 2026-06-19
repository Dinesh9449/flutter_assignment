import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/datamodels/booking_model.dart';
import 'package:flutter_app_assignment/providers/home_provider.dart';
import 'package:flutter_app_assignment/screenfeatures/mybookings/booking_detailsscreen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool isAvailable = true;

  @override
  Widget build(BuildContext context) {
    final dashboardData = ref.watch(homeProvider);

    final bookingsData = ref.watch(bookingsProvider);

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: SafeArea(
        child: dashboardData.when(
          data: (dashboard) {
            return RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(homeProvider);
                ref.invalidate(bookingsProvider);
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    /// HEADER
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Color(0xff5E2B97),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Namaste,",
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      dashboard.panditName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.notifications,
                                  color: Colors.amber,
                                ),
                              ),

                              CircleAvatar(
                                backgroundColor: Colors.amber,
                                child: Text(
                                  dashboard.panditName.substring(0, 1),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Available For Bookings",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),

                                Switch(
                                  value: isAvailable,
                                  activeColor: Colors.green,
                                  onChanged: (value) {
                                    setState(() {
                                      isAvailable = value;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Today's Overview",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              TextButton(
                                onPressed: () {},
                                child: const Text("View All"),
                              ),
                            ],
                          ),

                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.5,
                            children: [
                              DashboardCard(
                                title: "Bookings",
                                value: dashboard.availableBookings.toString(),
                                color: const Color(0xff7B61FF),
                              ),

                              DashboardCard(
                                title: "Active Rituals",
                                value: dashboard.activeRituals.toString(),
                                color: const Color(0xffF5B700),
                              ),

                              DashboardCard(
                                title: "Completed",
                                value: dashboard.completedBookings.toString(),
                                color: const Color(0xff2ECC71),
                              ),

                              DashboardCard(
                                title: "Earnings",
                                value: "₹${dashboard.earnings}",
                                color: const Color(0xffFF5E57),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text(
                                "New Booking Requests",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const Spacer(),

                              bookingsData.when(
                                data: (bookings) {
                                  final pendingBookings = bookings
                                      .where(
                                        (booking) =>
                                            booking.status == "Pending",
                                      )
                                      .toList();

                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.deepPurple,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      "${pendingBookings.length} New",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                },

                                loading: () => const SizedBox(),

                                error: (_, __) => const SizedBox(),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          bookingsData.when(
                            data: (bookings) {
                              final pendingBookings = bookings
                                  .where(
                                    (booking) => booking.status == "Pending",
                                  )
                                  .toList();

                              if (pendingBookings.isEmpty) {
                                return const Card(
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Center(
                                      child: Text("No Pending Requests"),
                                    ),
                                  ),
                                );
                              }

                              return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),

                                itemCount: pendingBookings.length > 3
                                    ? 3
                                    : pendingBookings.length,

                                itemBuilder: (context, index) {
                                  final booking = pendingBookings[index];

                                  return BookingCard(booking: booking);
                                },
                              );
                            },

                            loading: () => const Center(
                              child: CircularProgressIndicator(),
                            ),

                            error: (error, stackTrace) {
                              return Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(error.toString()),
                                ),
                              );
                            },
                          ),

                          /*
                              bookingsData.when(
                                data: (list) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.deepPurple,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "${list.length} New",
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                                loading: () => const SizedBox(),
                                error: (_, __) => const SizedBox(),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          bookingsData.when(
                            data: (bookings) {
                              return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: bookings.length > 3
                                    ? 3
                                    : bookings.length,
                                itemBuilder: (context, index) {
                                  final booking = bookings[index];

                                  return BookingCard(booking: booking);
                                },
                              );
                            },
                            loading: () => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            error: (e, stack) => Text(e.toString()),
                          ),*/
                          const SizedBox(height: 20),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xff5E2B97),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Today's Muhurtha",
                                  style: TextStyle(color: Colors.white70),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  dashboard.upcomingRitual,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  dashboard.ritualTime,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },

          loading: () => const Center(child: CircularProgressIndicator()),

          error: (e, stack) => Center(child: Text(e.toString())),
        ),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BookingDetailsScreen(booking: booking),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.deepPurple,
            child: Text(
              booking.customerName.substring(0, 1),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(booking.customerName),
          subtitle: Text(booking.service),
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
      ),
    );
  }
}
