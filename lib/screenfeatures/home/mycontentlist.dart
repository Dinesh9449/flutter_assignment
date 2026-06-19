import 'package:flutter/material.dart';
import 'package:flutter_app_assignment/screenfeatures/Earnings/earningscreen.dart';
import 'package:flutter_app_assignment/screenfeatures/mybookings/booking_screen.dart';
import 'package:flutter_app_assignment/screenfeatures/home/home_screen.dart';
import 'package:flutter_app_assignment/screenfeatures/profile/profile_screen.dart';

class Mycontentlist extends StatefulWidget {
  const Mycontentlist({super.key});

  @override
  State<Mycontentlist> createState() => _MycontentlistState();
}

class _MycontentlistState extends State<Mycontentlist> {
  int currentIndex = 0;
  final List<Widget> screens = [
    const HomeScreen(),
    const BookingsScreen(),
    const EarningsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xff6A1B9A),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            activeIcon: Icon(Icons.calendar_month),
            label: "Bookings",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet),
            label: "Earnings",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
