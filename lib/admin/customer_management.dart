// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // // import 'package:iconsax/iconsax.dart';
// // // import 'package:online_garage_management_system/admin/customer_form.dart';

// // // class CustomerManagementScreen extends StatefulWidget {
// // //   const CustomerManagementScreen({super.key});

// // //   @override
// // //   State<CustomerManagementScreen> createState() => _CustomerManagementScreenState();
// // // }

// // // class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
// // //   final List<Map<String, dynamic>> _customers = [
// // //     {
// // //       'id': '1',
// // //       'name': 'John Smith',
// // //       'email': 'john@email.com',
// // //       'phone': '+1234567890',
// // //       'vehicles': 2,
// // //       'avatar': 'JS',
// // //     },
// // //     {
// // //       'id': '2',
// // //       'name': 'Sarah Johnson',
// // //       'email': 'sarah@email.com',
// // //       'phone': '+1234567891',
// // //       'vehicles': 1,
// // //       'avatar': 'SJ',
// // //     },
// // //     {
// // //       'id': '3',
// // //       'name': 'Michael Brown',
// // //       'email': 'michael@email.com',
// // //       'phone': '+1234567892',
// // //       'vehicles': 3,
// // //       'avatar': 'MB',
// // //     },
// // //   ];

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.white,
// // //       appBar: AppBar(
// // //         title: Text(
// // //           'Customer Management',
// // //           style: TextStyle(
// // //             fontSize: 20.sp,
// // //             fontWeight: FontWeight.w600,
// // //             color: Colors.black,
// // //           ),
// // //         ),
// // //         backgroundColor: Colors.white,
// // //         elevation: 0,
// // //         actions: [
// // //           IconButton(
// // //             icon: Icon(Iconsax.search_normal, size: 22.sp),
// // //             onPressed: () {},
// // //           ),
// // //         ],
// // //       ),
// // //       floatingActionButton: FloatingActionButton(
// // //         onPressed: () => Navigator.push(
// // //           context,
// // //           MaterialPageRoute(
// // //             builder: (context) => CustomerFormScreen(),
// // //           ),
// // //         ),
// // //         backgroundColor: const Color(0xFF4361EE),
// // //         child: const Icon(Iconsax.add, color: Colors.white),
// // //       ),
// // //       body: Padding(
// // //         padding: EdgeInsets.symmetric(horizontal: 16.sp),
// // //         child: Column(
// // //           children: [
// // //             // Customer Stats
// // //             _buildCustomerStats(),
// // //             SizedBox(height: 16.h),

// // //             // Customers List
// // //             Expanded(
// // //               child: ListView.separated(
// // //                 itemCount: _customers.length,
// // //                 separatorBuilder: (context, index) => SizedBox(height: 12.h),
// // //                 itemBuilder: (context, index) {
// // //                   final customer = _customers[index];
// // //                   return _buildCustomerCard(customer);
// // //                 },
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildCustomerStats() {
// // //     return Container(
// // //       padding: EdgeInsets.all(16.sp),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(12.r),
// // //         border: Border.all(color: Colors.grey.shade200),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           _buildStatItem('Total', '${_customers.length}', Color(0xFF4361EE)),
// // //           _buildDivider(),
// // //           _buildStatItem('Vehicles', '${_customers.fold(0, (sum, customer) => sum + (customer['vehicles'] as int))}', Color(0xFF3A0CA3)),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //   Widget _buildStatItem(String title, String value, Color color) {
// // //   return Expanded(
// // //     child: Container(
// // //       padding: EdgeInsets.symmetric(vertical: 8.h),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(8.r),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Text(
// // //             value,
// // //             style: TextStyle(
// // //               fontSize: 20.sp,
// // //               fontWeight: FontWeight.w700,
// // //               color: color,
// // //             ),
// // //           ),
// // //           SizedBox(height: 4.h),
// // //           Text(
// // //             title,
// // //             style: TextStyle(
// // //               fontSize: 12.sp,
// // //               color: Colors.grey.shade600,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     ),
// // //   );
// // // }

// // // Widget _buildDivider() {
// // //   return Container(
// // //     width: 1.w,
// // //     height: 40.h,
// // //     margin: EdgeInsets.symmetric(vertical: 4.h),
// // //     color: Colors.grey.shade200,
// // //   );
// // // }

// // //   Widget _buildCustomerCard(Map<String, dynamic> customer) {
// // //     return InkWell(
// // //       onTap: () => Navigator.push(
// // //         context,
// // //         MaterialPageRoute(
// // //           builder: (context) => CustomerFormScreen(customer: customer),
// // //         ),
// // //       ),
// // //       child: Container(
// // //         padding: EdgeInsets.all(16.sp),
// // //         decoration: BoxDecoration(
// // //           color: Colors.white,
// // //           borderRadius: BorderRadius.circular(12.r),
// // //           border: Border.all(color: Colors.grey.shade200),
// // //         ),
// // //         child: Row(
// // //           children: [
// // //             // Avatar
// // //             Container(
// // //               width: 48.w,
// // //               height: 48.h,
// // //               decoration: BoxDecoration(
// // //                 color: Color(0xFF4361EE).withOpacity(0.1),
// // //                 shape: BoxShape.circle,
// // //               ),
// // //               child: Center(
// // //                 child: Text(
// // //                   customer['avatar'],
// // //                   style: TextStyle(
// // //                     fontSize: 18.sp,
// // //                     fontWeight: FontWeight.bold,
// // //                     color: Color(0xFF4361EE),
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //             SizedBox(width: 16.w),

// // //             // Customer Info
// // //             Expanded(
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   Text(
// // //                     customer['name'],
// // //                     style: TextStyle(
// // //                       fontSize: 16.sp,
// // //                       fontWeight: FontWeight.w600,
// // //                     ),
// // //                   ),
// // //                   SizedBox(height: 4.h),
// // //                   Text(
// // //                     customer['email'],
// // //                     style: TextStyle(
// // //                       fontSize: 12.sp,
// // //                       color: Colors.grey.shade600,
// // //                     ),
// // //                   ),
// // //                   SizedBox(height: 4.h),
// // //                   Row(
// // //                     children: [
// // //                       Icon(Iconsax.call, size: 14.sp, color: Colors.grey.shade500),
// // //                       SizedBox(width: 4.w),
// // //                       Text(
// // //                         customer['phone'],
// // //                         style: TextStyle(
// // //                           fontSize: 12.sp,
// // //                           color: Colors.grey.shade600,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),

// // //             // Vehicle Count
// // //             Container(
// // //               padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
// // //               decoration: BoxDecoration(
// // //                 color: Color(0xFF3A0CA3).withOpacity(0.1),
// // //                 borderRadius: BorderRadius.circular(4.r),
// // //               ),
// // //               child: Row(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 children: [
// // //                   Icon(Iconsax.car, size: 14.sp, color: Color(0xFF3A0CA3)),
// // //                   SizedBox(width: 4.w),
// // //                   Text(
// // //                     '${customer['vehicles']}',
// // //                     style: TextStyle(
// // //                       fontSize: 12.sp,
// // //                       color: Color(0xFF3A0CA3),
// // //                       fontWeight: FontWeight.w600,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:iconsax/iconsax.dart';
// // import 'package:online_garage_management_system/admin/customer_form.dart';

// // class CustomerManagementScreen extends StatefulWidget {
// //   const CustomerManagementScreen({super.key});

// //   @override
// //   State<CustomerManagementScreen> createState() =>
// //       _CustomerManagementScreenState();
// // }

// // class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
// //   int _currentTab = 0;
// //   final List<Map<String, dynamic>> _customers = [
// //     {
// //       'id': '1',
// //       'name': 'John Smith',
// //       'email': 'john@email.com',
// //       'phone': '+1 234 567 8900',
// //       'vehicles': 2,
// //       'avatar': 'JS',
// //     },
// //     {
// //       'id': '2',
// //       'name': 'Sarah Johnson',
// //       'email': 'sarah@email.com',
// //       'phone': '+1 234 567 8901',
// //       'vehicles': 1,
// //       'avatar': 'SJ',
// //     },
// //     {
// //       'id': '3',
// //       'name': 'Michael Brown',
// //       'email': 'michael@email.com',
// //       'phone': '+1 234 567 8902',
// //       'vehicles': 3,
// //       'avatar': 'MB',
// //     },
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         centerTitle: true,
// //         automaticallyImplyLeading: false,
// //         title: Text(
// //           'Customer Management',
// //           style: TextStyle(
// //             fontSize: 14.sp,
            
// //             fontWeight: FontWeight.w400,
// //             color: Colors.grey.shade800,
// //           ),
          
// //         ),
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: Icon(
// //               Iconsax.search_normal,
// //               size: 22.sp,
// //               color: Colors.grey.shade600,
// //             ),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed:
// //             () => Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (_) => CustomerFormScreen()),
// //             ),
// //         backgroundColor: const Color(0xFF4361EE),
// //         child: const Icon(Iconsax.add, color: Colors.white),
// //       ),
// //       body: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 16.sp),
// //         child: Column(
// //           children: [
// //             // Filter Tabs (Matching Assigned Work style)
// //             Container(
// //               height: 40.h,
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(8.r),
// //                 border: Border.all(color: Colors.grey.shade200),
// //               ),
// //               child: Row(
// //                 children: [
// //                   _buildTabItem('All', 0),
// //                   _buildDivider(),
// //                   _buildTabItem('Regular', 1),
// //                   _buildDivider(),
// //                   _buildTabItem('New', 2),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(height: 16.h),

// //             // Stats Cards (Matching Assigned Work style)
// //             Row(
// //               children: [
// //                 _buildStatCard(
// //                   'Total',
// //                   _customers.length.toString(),
// //                   const Color(0xFF4361EE),
// //                 ),
// //                 SizedBox(width: 12.w),
// //                 _buildStatCard(
// //                   'Vehicles',
// //                   _customers
// //                       .fold<int>(
// //                         0,
// //                         (int sum, c) => sum + (c['vehicles'] as int),
// //                       )
// //                       .toString(),
// //                   const Color(0xFF3A0CA3),
// //                 ),
// //               ],
// //             ),
// //             SizedBox(height: 24.h),

// //             // Customer List (Matching Assigned Work card style)
// //             Expanded(
// //               child: ListView.separated(
// //                 itemCount: _customers.length,
// //                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
// //                 itemBuilder:
// //                     (_, index) => _buildCustomerCard(_customers[index]),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Matching Assigned Work tab style
// //   Widget _buildTabItem(String label, int index) {
// //     final isSelected = _currentTab == index;
// //     return Expanded(
// //       child: GestureDetector(
// //         onTap: () => setState(() => _currentTab = index),
// //         child: Container(
// //           decoration: BoxDecoration(
// //             color: isSelected ? const Color(0xFF4361EE).withOpacity(0.1) : null,
// //             borderRadius: BorderRadius.circular(6.r),
// //           ),
// //           child: Center(
// //             child: Text(
// //               label,
// //               style: TextStyle(
// //                 fontSize: 12.sp,
// //                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
// //                 color:
// //                     isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // Matching Assigned Work divider style
// //   Widget _buildDivider() {
// //     return Container(width: 1.w, height: 20.h, color: Colors.grey.shade200);
// //   }

// //   // Matching Assigned Work stat card style
// //   Widget _buildStatCard(String title, String value, Color color) {
// //     return Expanded(
// //       child: Container(
// //         padding: EdgeInsets.all(16.sp),
// //         decoration: BoxDecoration(
// //           color: color.withOpacity(0.1),
// //           borderRadius: BorderRadius.circular(12.r),
// //           border: Border.all(color: color.withOpacity(0.3)),
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               title,
// //               style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
// //             ),
// //             SizedBox(height: 4.h),
// //             Text(
// //               value,
// //               style: TextStyle(
// //                 fontSize: 20.sp,
// //                 fontWeight: FontWeight.bold,
// //                 color: color,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Matching Assigned Work card style
// //   Widget _buildCustomerCard(Map<String, dynamic> customer) {
// //     return Container(
// //       padding: EdgeInsets.all(16.sp),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12.r),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.withOpacity(0.05),
// //             blurRadius: 10,
// //             offset: const Offset(0, 4),
// //           ),
// //         ],
// //         border: Border.all(color: Colors.grey.shade200),
// //       ),
// //       child: Row(
// //         children: [
// //           // Avatar (Matching Assigned Work style)
// //           Container(
// //             width: 40.w,
// //             height: 40.h,
// //             decoration: BoxDecoration(
// //               color: const Color(0xFF4361EE).withOpacity(0.1),
// //               borderRadius: BorderRadius.circular(8.r),
// //             ),
// //             child: Center(
// //               child: Text(
// //                 customer['avatar'],
// //                 style: TextStyle(
// //                   fontSize: 16.sp,
// //                   fontWeight: FontWeight.bold,
// //                   color: const Color(0xFF4361EE),
// //                 ),
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 12.w),

// //           // Customer Info
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   customer['name'],
// //                   style: TextStyle(
// //                     fontSize: 14.sp,
// //                     fontWeight: FontWeight.w600,
// //                     color: Colors.grey.shade800,
// //                   ),
// //                 ),
// //                 SizedBox(height: 4.h),
// //                 Text(
// //                   customer['email'],
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: Colors.grey.shade600,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           // Vehicle Count (Matching Assigned Work badge style)
// //           Container(
// //             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
// //             decoration: BoxDecoration(
// //               color: const Color(0xFF3A0CA3).withOpacity(0.1),
// //               borderRadius: BorderRadius.circular(4.r),
// //             ),
// //             child: Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(Iconsax.car, size: 14.sp, color: const Color(0xFF3A0CA3)),
// //                 SizedBox(width: 4.w),
// //                 Text(
// //                   customer['vehicles'].toString(),
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: const Color(0xFF3A0CA3),
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';


// class CustomerManagementScreen extends StatefulWidget {
//   const CustomerManagementScreen({super.key});

//   @override
//   State<CustomerManagementScreen> createState() => _CustomerManagementScreenState();
// }

// class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
//   int _currentTab = 0;
//   final List<Map<String, dynamic>> _customers = [
//     {
//       'id': 'CUST-001',
//       'name': 'Abdiaziiz',
//       'email': 'abdiaziiz@customer.com',
//       'phone': '+252 61 234 5678',
//       'vehicles': 2,
//       'status': 'Active',
//       'joinDate': '2023-01-15',
//     },
//     {
//       'id': 'CUST-002',
//       'name': 'Abukar',
//       'email': 'abukar@customer.com',
//       'phone': '+252 62 345 6789',
//       'vehicles': 1,
//       'status': 'Active',
//       'joinDate': '2023-02-20',
//     },
//     {
//       'id': 'CUST-003',
//       'name': 'Mohamed',
//       'email': 'mohamed@customer.com',
//       'phone': '+252 63 456 7890',
//       'vehicles': 3,
//       'status': 'Inactive',
//       'joinDate': '2023-03-10',
//     },
//     {
//       'id': 'CUST-004',
//       'name': 'Hamda',
//       'email': 'hamda@customer.com',
//       'phone': '+252 64 567 8901',
//       'vehicles': 1,
//       'status': 'Active',
//       'joinDate': '2023-04-05',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         centerTitle: true,
//         title: Text(
//           'Customer Management',
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w400,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Iconsax.search_normal, size: 22.sp, color: Colors.grey.shade600),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => CustomerFormScreen()),
//         ),
//         backgroundColor: const Color(0xFF4361EE),
//         child: const Icon(Iconsax.add, color: Colors.white),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.sp),
//         child: Column(
//           children: [
//             // Filter Tabs
//             Container(
//               height: 40.h,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(8.r),
//                 border: Border.all(color: Colors.grey.shade200),
//               ),
//               child: Row(
//                 children: [
//                   _buildTabItem('All', 0),
//                   _buildDivider(),
//                   _buildTabItem('Active', 1),
//                   _buildDivider(),
//                   _buildTabItem('Inactive', 2),
//                 ],
//               ),
//             ),
//             SizedBox(height: 16.h),

//             // Stats Cards
//             Row(
//               children: [
//                 _buildStatCard('Total', _customers.length.toString(), const Color(0xFF4361EE)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard(
//                   'Active', 
//                   _customers.where((c) => c['status'] == 'Active').length.toString(), 
//                   const Color(0xFF3A0CA3),
//                 ),
//                 SizedBox(width: 12.w),
//                 _buildStatCard(
//                   'Vehicles', 
//                   _customers.fold(0, (sum, customer) => sum + (customer['vehicles'] as int)).toString(), 
//                   const Color(0xFF4CC9F0),
//                 ),
//               ],
//             ),
//             SizedBox(height: 24.h),

//             // Customer List
//             Expanded(
//               child: ListView.separated(
//                 itemCount: _customers.length,
//                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                 itemBuilder: (_, index) => _buildCustomerCard(_customers[index]),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(String title, String value, Color color) {
//     return Expanded(
//       child: Container(
//         height: 100.h,
//         padding: EdgeInsets.all(16.sp),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(12.r),
//           border: Border.all(color: color.withOpacity(0.3)),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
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

//   Widget _buildCustomerCard(Map<String, dynamic> customer) {
//     return InkWell(
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => CustomerFormScreen(customer: customer),
//         ),
//       ),
//       child: Container(
//         padding: EdgeInsets.all(16.sp),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.05),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           border: Border.all(color: Colors.grey.shade200),
//         ),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Container(
//                   width: 40.w,
//                   height: 40.h,
//                   decoration: BoxDecoration(
//                     color: _getStatusColor(customer['status']).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(8.r),
//                   ),
//                   child: Center(
//                     child: Icon(
//                       Iconsax.user,
//                       size: 20.sp,
//                       color: _getStatusColor(customer['status']),
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         customer['name'],
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.grey.shade800,
//                         ),
//                       ),
//                       SizedBox(height: 4.h),
//                       Text(
//                         customer['email'],
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       customer['joinDate'],
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(customer['status']).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(4.r),
//                       ),
//                       child: Text(
//                         customer['status'],
//                         style: TextStyle(
//                           fontSize: 10.sp,
//                           color: _getStatusColor(customer['status']),
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 12.h),
//             Divider(color: Colors.grey.shade200),
//             SizedBox(height: 12.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     Icon(Iconsax.call, size: 14.sp, color: Colors.grey.shade500),
//                     SizedBox(width: 4.w),
//                     Text(
//                       customer['phone'],
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Icon(Iconsax.car, size: 14.sp, color: Colors.grey.shade500),
//                     SizedBox(width: 4.w),
//                     Text(
//                       '${customer['vehicles']} Vehicle${customer['vehicles'] == 1 ? '' : 's'}',
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'Active':
//         return const Color(0xFF66BB6A);
//       case 'Inactive':
//         return const Color(0xFFEF5350);
//       default:
//         return Colors.grey;
//     }
//   }

//   Widget _buildTabItem(String label, int index) {
//     final isSelected = _currentTab == index;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => _currentTab = index),
//         child: Container(
//           decoration: BoxDecoration(
//             color: isSelected ? const Color(0xFF4361EE).withOpacity(0.1) : null,
//             borderRadius: BorderRadius.circular(6.r),
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//                 color: isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDivider() {
//     return Container(
//       width: 1.w,
//       height: 20.h,
//       color: Colors.grey.shade200,
//     );
//   }
// }