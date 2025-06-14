// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:iconsax/iconsax.dart';

// // class DashboardScreen extends StatefulWidget {
// //   const DashboardScreen({super.key});

// //   @override
// //   State<DashboardScreen> createState() => _DashboardScreenState();
// // }

// // class _DashboardScreenState extends State<DashboardScreen> {
// //   int _currentIndex = 0;
// //   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       key: _scaffoldKey,
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Iconsax.menu_1, color: Colors.grey.shade800, size: 24.sp),
// //           onPressed: () => _scaffoldKey.currentState?.openDrawer(),
// //         ),
// //         actions: [
// //           IconButton(
// //             icon: Icon(Iconsax.notification, color: Colors.grey.shade800, size: 24.sp),
// //             onPressed: () {},
// //           ),
// //           SizedBox(width: 8.w),
// //           Padding(
// //             padding: EdgeInsets.only(right: 16.w),
// //             child: CircleAvatar(
// //               radius: 18.r,
// //               backgroundColor: const Color(0xFF4361EE).withOpacity(0.1),
// //               child: Text(
// //                 "A",
// //                 style: TextStyle(
// //                   color: const Color(0xFF4361EE),
// //                   fontWeight: FontWeight.bold,
// //                   fontSize: 16.sp,
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //       drawer: _buildDrawer(),
// //       body: IndexedStack(
// //         index: _currentIndex,
// //         children: const [
// //           Center(child: Text("Assigned Work")),
// //           Center(child: Text("User Management")),
// //           Center(child: Text("Billing & Invoicing")),
// //           Center(child: Text("Customer Management")),
// //           Center(child: Text("Booking Management")),
// //           Center(child: Text("Service Management")),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildDrawer() {
// //     return Drawer(
// //       backgroundColor: Colors.white,
// //       width: 280.w,
// //       child: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // Drawer Header
// //             Container(
// //               width: double.infinity,
// //               padding: EdgeInsets.only(top: 40.h, bottom: 24.h, left: 24.w, right: 24.w),
// //               decoration: BoxDecoration(
// //                 gradient: const LinearGradient(
// //                   colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
// //                   begin: Alignment.topLeft,
// //                   end: Alignment.bottomRight,
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: const Color(0xFF4361EE).withOpacity(0.3),
// //                     blurRadius: 10,
// //                     offset: const Offset(0, 4),
// //                   )
// //                 ],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   CircleAvatar(
// //                     radius: 30.r,
// //                     backgroundColor: Colors.white.withOpacity(0.2),
// //                     child: Icon(
// //                       Iconsax.user,
// //                       size: 30.sp,
// //                       color: Colors.white,
// //                     ),
// //                   ),
// //                   SizedBox(height: 16.h),
// //                   Text(
// //                     "Admin Portal",
// //                     style: TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 20.sp,
// //                       fontWeight: FontWeight.w700,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   Text(
// //                     "admin@garagepro.com",
// //                     style: TextStyle(
// //                       color: Colors.white.withOpacity(0.8),
// //                       fontSize: 12.sp,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // Drawer Menu Items
// //             Padding(
// //               padding: EdgeInsets.symmetric(vertical: 16.h),
// //               child: Column(
// //                 children: [
// //                   _buildDrawerItem(
// //                     icon: Iconsax.timer,
// //                     title: "Assigned Work",
// //                     index: 0,
// //                   ),
// //                   _buildDrawerItem(
// //                     icon: Iconsax.profile_2user,
// //                     title: "User Management",
// //                     index: 1,
// //                   ),
// //                   _buildDrawerItem(
// //                     icon: Iconsax.receipt,
// //                     title: "Billing & Invoicing",
// //                     index: 2,
// //                   ),
// //                   _buildDrawerItem(
// //                     icon: Iconsax.profile_circle,
// //                     title: "Customer Management",
// //                     index: 3,
// //                   ),
// //                   _buildDrawerItem(
// //                     icon: Iconsax.calendar,
// //                     title: "Booking Management",
// //                     index: 4,
// //                   ),
// //                   _buildDrawerItem(
// //                     icon: Iconsax.setting_2,
// //                     title: "Service Management",
// //                     index: 5,
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // Divider
// //             Padding(
// //               padding: EdgeInsets.symmetric(horizontal: 24.w),
// //               child: Divider(color: Colors.grey.shade300),
// //             ),

// //             // Additional Options
// //             Padding(
// //               padding: EdgeInsets.symmetric(vertical: 8.h),
// //               child: Column(
// //                 children: [
// //                   ListTile(
// //                     leading: Icon(Iconsax.setting, size: 22.sp, color: Colors.grey.shade600),
// //                     title: Text(
// //                       "Settings",
// //                       style: TextStyle(
// //                         fontSize: 14.sp,
// //                         color: Colors.grey.shade800,
// //                       ),
// //                     ),
// //                     onTap: () {},
// //                   ),
// //                   ListTile(
// //                     leading: Icon(Iconsax.logout, size: 22.sp, color: Colors.grey.shade600),
// //                     title: Text(
// //                       "Logout",
// //                       style: TextStyle(
// //                         fontSize: 14.sp,
// //                         color: Colors.grey.shade800,
// //                       ),
// //                     ),
// //                     onTap: () {},
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDrawerItem({
// //     required IconData icon,
// //     required String title,
// //     required int index,
// //   }) {
// //     return ListTile(
// //       leading: Icon(
// //         icon,
// //         size: 22.sp,
// //         color: _currentIndex == index ? const Color(0xFF4361EE) : Colors.grey.shade600,
// //       ),
// //       title: Text(
// //         title,
// //         style: TextStyle(
// //           fontSize: 14.sp,
// //           fontWeight: _currentIndex == index ? FontWeight.w600 : FontWeight.normal,
// //           color: _currentIndex == index ? const Color(0xFF4361EE) : Colors.grey.shade800,
// //         ),
// //       ),
// //       minLeadingWidth: 0,
// //       contentPadding: EdgeInsets.symmetric(horizontal: 24.w),
// //       onTap: () {
// //         setState(() {
// //           _currentIndex = index;
// //         });
// //         Navigator.pop(context);
// //       },
// //     );
// //   }
// // }


// import 'package:Garage/admin/booking_management.dart';
// import 'package:Garage/admin/customer_management.dart';
// import 'package:Garage/admin/user_management.dart';
// import 'package:Garage/admin/vehicles.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';



// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(360, 690),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (_, child) {
//         return MaterialApp(
//           title: 'GaragePro Admin',
//           debugShowCheckedModeBanner: false,
//           theme: ThemeData(
//             primarySwatch: Colors.blue,
//             scaffoldBackgroundColor: Colors.white,
//           ),
//           home: const DashboardScreen(),
//         );
//       },
//     );
//   }
// }

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int _currentIndex = 0;
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   // Screens for each feature
//   final List<Widget> _screens = [
//   const AssignedWorkScreen(),         // Now first (index 0)
//   const UserManagementScreen(),     // Auth (index 1)
//   //const ServiceManagementScreen(),  // Service (index 2)
//   const VehiclesScreen(),  // Vehicles (index 3)
//   const BookingManagementScreen(),  // Booking (index 4)
//   const CustomerManagementScreen(), // Customer (index 5)
// ];
//   // final List<Widget> _screens = [
//   //   const AssignedWorkScreen(),
//   //   const UserManagementScreen(),
//   //   const BillingInvoicingScreen(),
//   //   const CustomerManagementScreen(),
//   //   const BookingManagementScreen(),
//   //   const ServiceManagementScreen(),
//   //   const Vehiclesscreen(),
//   // ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Iconsax.menu_1, color: Colors.grey.shade800, size: 24.sp),
//           onPressed: () => _scaffoldKey.currentState?.openDrawer(),
//         ),
//         actions: [
//           IconButton(
//             icon: Badge(
//               smallSize: 8.sp,
//               child: Icon(Iconsax.notification, color: Colors.grey.shade800, size: 24.sp),
//             ),
//             onPressed: () {},
//           ),
//           SizedBox(width: 8.w),
//           // Padding(
//           //   padding: EdgeInsets.only(right: 16.w),
//           //   child: const CircleAvatar(
//           //     backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
//           //     radius: 18,
//           //   ),
//           // ),
//         ],
//       ),
//       drawer: _buildDrawer(),
//       body: _screens[_currentIndex],
//     );
//   }

//   Widget _buildDrawer() {
//     return Drawer(
//       backgroundColor: Colors.white,
//       width: 280.w,
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Drawer Header
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.only(top: 40.h, bottom: 24.h, left: 24.w, right: 24.w),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFF4361EE).withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   )
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const CircleAvatar(
//                     radius: 30,
//                     //backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
//                   ),
//                   SizedBox(height: 16.h),
//                   Text(
//                     "Admin Portal",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Text(
//                     "admin@garagepro.com",
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 12.sp,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Drawer Menu Items
//             // Padding(
//             //   padding: EdgeInsets.symmetric(vertical: 16.h),
//             //   child: Column(
//             //     children: [
//             //       _buildDrawerItem(
//             //         icon: Iconsax.timer,
//             //         title: "Assigned Work",
//             //         index: 0,
//             //       ),
//             //       _buildDrawerItem(
//             //         icon: Iconsax.profile_2user,
//             //         title: "User Management",
//             //         index: 1,
//             //       ),
//             //       _buildDrawerItem(
//             //         icon: Iconsax.receipt,
//             //         title: "Billing & Invoicing",
//             //         index: 2,
//             //       ),
//             //       _buildDrawerItem(
//             //         icon: Iconsax.profile_circle,
//             //         title: "Customer Management",
//             //         index: 3,
//             //       ),
//             //       _buildDrawerItem(
//             //         icon: Iconsax.calendar,
//             //         title: "Booking Management",
//             //         index: 4,
//             //       ),
//             //       _buildDrawerItem(
//             //         icon: Iconsax.setting_2,
//             //         title: "Service Management",
//             //         index: 5,
//             //       ),
//             //         _buildDrawerItem(
//             //         icon: Iconsax.setting_2,
//             //         title: "Vehicle Managemnt",
//             //         index: 6,
//             //       ),
//             //     ],
//             //   ),
//             // ),
//             Padding(
//   padding: EdgeInsets.symmetric(vertical: 16.h),
//   child: Column(
//     children: [
//       _buildDrawerItem(
//         icon: Iconsax.timer,
//         title: "Assign Work",  // Now first item
//         index: 0,
//       ),
//       _buildDrawerItem(
//         icon: Iconsax.profile_2user,
//         title: "User Management",  // Auth
//         index: 1,
//       ),
//       _buildDrawerItem(
//         icon: Iconsax.setting_2,
//         title: "Service Management",
//         index: 2,
//       ),
//       _buildDrawerItem(
//         icon: Iconsax.car,
//         title: "Vehicle Management",
//         index: 3,
//       ),
//       _buildDrawerItem(
//         icon: Iconsax.calendar,
//         title: "Booking Management",
//         index: 4,
//       ),
//       _buildDrawerItem(
//         icon: Iconsax.profile_circle,
//         title: "Customer Management",
//         index: 5,
//       ),
//     ],
//   ),
// ),

//             // Divider
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 24.w),
//               child: Divider(color: Colors.grey.shade300),
//             ),

//             // Additional Options
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 8.h),
//               child: Column(
//                 children: [
//                   ListTile(
//                     leading: Icon(Iconsax.setting, size: 22.sp, color: Colors.grey.shade600),
//                     title: Text(
//                       "Settings",
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     onTap: () {
//                       Navigator.pop(context);
//                       // Navigate to settings screen
//                     },
//                   ),
//                   ListTile(
//                     leading: Icon(Iconsax.logout, size: 22.sp, color: Colors.grey.shade600),
//                     title: Text(
//                       "Logout",
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     onTap: () {
//                       Navigator.pop(context);
//                       // Handle logout
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDrawerItem({
//     required IconData icon,
//     required String title,
//     required int index,
//   }) {
//     return ListTile(
//       leading: Icon(
//         icon,
//         size: 22.sp,
//         color: _currentIndex == index ? const Color(0xFF4361EE) : Colors.grey.shade600,
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//           fontSize: 14.sp,
//           fontWeight: _currentIndex == index ? FontWeight.w600 : FontWeight.normal,
//           color: _currentIndex == index ? const Color(0xFF4361EE) : Colors.grey.shade800,
//         ),
//       ),
//       minLeadingWidth: 0,
//       contentPadding: EdgeInsets.symmetric(horizontal: 24.w),
//       onTap: () {
//         setState(() {
//           _currentIndex = index;
//         });
//         Navigator.pop(context);
//       },
//     );
//   }
// }

// // Sample Screens for Each Feature
// class AssignedWorkScreen extends StatelessWidget {
//   const AssignedWorkScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.all(16.sp),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Assigned Work",
//             style: TextStyle(
//               fontSize: 24.sp,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey.shade800,
//             ),
//           ),
//           SizedBox(height: 16.h),
//           _buildStatsRow(),
//           SizedBox(height: 24.h),
//           _buildPendingJobsList(),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatsRow() {
//     return Row(
//       children: [
//         _buildStatCard("Pending", "12", const Color(0xFFFFA726)),
//         SizedBox(width: 12.w),
//         _buildStatCard("In Progress", "8", const Color(0xFF42A5F5)),
//         SizedBox(width: 12.w),
//         _buildStatCard("Completed", "24", const Color(0xFF66BB6A)),
//       ],
//     );
//   }

//   Widget _buildStatCard(String title, String value, Color color) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(16.sp),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(12.r),
//           border: Border.all(color: color.withOpacity(0.3)),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//             SizedBox(height: 4.h),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 20.sp,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPendingJobsList() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Pending Assignments",
//           style: TextStyle(
//             fontSize: 18.sp,
//             fontWeight: FontWeight.w600,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         SizedBox(height: 12.h),
//         ListView.separated(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: 5,
//           separatorBuilder: (context, index) => SizedBox(height: 12.h),
//           itemBuilder: (context, index) {
//             return Container(
//               padding: EdgeInsets.all(16.sp),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.1),
//                     spreadRadius: 1,
//                     blurRadius: 5,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 40.w,
//                     height: 40.h,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4361EE).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(8.r),
//                     ),
//                     child: Icon(
//                       Iconsax.car,
//                       color: const Color(0xFF4361EE),
//                       size: 20.sp,
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Oil Change",
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.grey.shade800,
//                           ),
//                         ),
//                         SizedBox(height: 4.h),
//                         Text(
//                           "Toyota Camry • ABC123",
//                           style: TextStyle(
//                             fontSize: 12.sp,
//                             color: Colors.grey.shade600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Icon(
//                     Iconsax.arrow_right_3,
//                     size: 16.sp,
//                     color: Colors.grey.shade500,
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// // Other Feature Screens (simplified for example)





