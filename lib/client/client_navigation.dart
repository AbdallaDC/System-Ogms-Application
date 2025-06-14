
import 'package:flutter/material.dart';

import 'package:iconly/iconly.dart';
import 'package:online_garage_management_system/client/Home_client.dart';
import 'package:online_garage_management_system/client/booking_screen.dart';
import 'package:online_garage_management_system/client/profile_screen.dart';
import 'package:online_garage_management_system/client/services_screen.dart';


class ClientNavigation extends StatefulWidget {
  const ClientNavigation({super.key});

  @override
  State<ClientNavigation> createState() => _ClientNavigationState();
}

class _ClientNavigationState extends State<ClientNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ClientHomeScreen(),
    const ClientBookingScreen(),
    const ClientServicesScreen(),
    ClientProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: const Color(0xFF4361EE),
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w300,  // Light font weight
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w300,  // Light font weight
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.home, size: 24),
            activeIcon: Icon(IconlyBold.home, size: 24),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.calendar, size: 24),
            activeIcon: Icon(IconlyBold.calendar, size: 24),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.setting, size: 24),
            activeIcon: Icon(IconlyBold.setting, size: 24),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.profile, size: 24),
            activeIcon: Icon(IconlyBold.profile, size: 24),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}