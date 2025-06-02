// import 'package:flutter/material.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/client/booking_screen.dart';
// import 'package:online_garage_management_system/client/client.dart';
// import 'package:online_garage_management_system/client/profile_screen.dart';
// import 'package:online_garage_management_system/client/vehicle_screen.dart';


// class ClientNavigation extends StatefulWidget {
//   const ClientNavigation({super.key});

//   @override
//   State<ClientNavigation> createState() => _ClientNavigationState();
// }

// class _ClientNavigationState extends State<ClientNavigation> {
//   int _currentIndex = 0;

//   final List<Widget> _screens = [
//     const ClientHomeScreen(),
//     const ClientBookingsScreen(),
//     const ClientVehiclesScreen(),
//      ClientProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => setState(() => _currentIndex = index),
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: const Color(0xFF4361EE),
//         unselectedItemColor: Colors.grey.shade600,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.calendar),
//             label: 'Bookings',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.car),
//             label: 'Vehicles',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.user),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/client/booking_screen.dart';
// import 'package:online_garage_management_system/client/client.dart';
// import 'package:online_garage_management_system/client/profile_screen.dart';
// import 'package:online_garage_management_system/client/vehicle_screen.dart';
// import 'package:online_garage_management_system/client/services_screen.dart'; // NEW

// class ClientNavigation extends StatefulWidget {
//   const ClientNavigation({super.key});

//   @override
//   State<ClientNavigation> createState() => _ClientNavigationState();
// }

// class _ClientNavigationState extends State<ClientNavigation> {
//   int _currentIndex = 0;

//   final List<Widget> _screens = [
//     const ClientHomeScreen(),
//     const ClientBookingsScreen(),
//     const ClientVehiclesScreen(),
     
//     const ClientServicesScreen(), 
//      ClientProfileScreen(),
  
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => setState(() => _currentIndex = index),
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: const Color(0xFF4361EE),
//         unselectedItemColor: Colors.grey.shade600,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.calendar),
//             label: 'Bookings',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.car),
//             label: 'Vehicles',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.setting), 
//             label: 'Services',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Iconsax.user),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:online_garage_management_system/client/booking_screen.dart';
import 'package:online_garage_management_system/client/Home_client.dart';
import 'package:online_garage_management_system/client/profile_screen.dart';
import 'package:online_garage_management_system/client/vehicle_screen.dart';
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
    const ClientBookingsScreen(),
    const ClientVehiclesScreen(),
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
        selectedItemColor: const Color(0xFF4361EE),
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.home),
            activeIcon: Icon(IconlyBold.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.calendar),
            activeIcon: Icon(IconlyBold.calendar),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.work), // Represents vehicles/garage
            activeIcon: Icon(IconlyBold.work),
            label: 'Vehicles',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.setting),
            activeIcon: Icon(IconlyBold.setting),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconlyLight.profile),
            activeIcon: Icon(IconlyBold.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}