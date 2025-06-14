
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';



// class MechanicNavigation extends StatefulWidget {
//   const MechanicNavigation({super.key});

//   @override
//   State<MechanicNavigation> createState() => _MechanicNavigationState();
// }

// class _MechanicNavigationState extends State<MechanicNavigation> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     const DashboardScreen(),
//     const AssignedWork(),
//     //const CompletedJobsScreen(),
//   ];

//   final List<String> _titles = [
//     'Dashboard',
//     'Assigned Work',
//     'Completed Jobs',
//   ];

//   void _onSelectItem(int index) {
//     Navigator.pop(context);
//     setState(() => _selectedIndex = index);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xFF4361EE),
//         title: Text(
//           _titles[_selectedIndex],
//           style: TextStyle(
//             fontSize: 18.sp,
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//       drawer: Drawer(
//         child: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//               DrawerHeader(
//                 decoration: const BoxDecoration(
//                   color: Colors.transparent,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const CircleAvatar(
//                       radius: 28,
//                       backgroundColor: Colors.white,
//                       child: Icon(Iconsax.user, color: Color(0xFF4361EE)),
//                     ),
//                     SizedBox(height: 8.h),
//                     Text(
//                       'Mechanic Panel',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               ListTile(
//                 leading: const Icon(Iconsax.category, color: Colors.white),
//                 title: const Text('Dashboard', style: TextStyle(color: Colors.white)),
//                 onTap: () => _onSelectItem(0),
//               ),
//               ListTile(
//                 leading: const Icon(Iconsax.task_square, color: Colors.white),
//                 title: const Text('Assigned Work', style: TextStyle(color: Colors.white)),
//                 onTap: () => _onSelectItem(1),
//               ),
//               ListTile(
//                 leading: const Icon(Iconsax.tick_square, color: Colors.white),
//                 title: const Text('Completed Jobs', style: TextStyle(color: Colors.white)),
//                 onTap: () => _onSelectItem(2),
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: _screens[_selectedIndex],
//     );
//   }
// }
