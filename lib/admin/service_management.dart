

// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:iconsax/iconsax.dart';

// // class ServiceManagementScreen extends StatefulWidget {
// //   const ServiceManagementScreen({super.key});

// //   @override
// //   State<ServiceManagementScreen> createState() => _ServiceManagementScreenState();
// // }

// // class _ServiceManagementScreenState extends State<ServiceManagementScreen> {
// //   int _currentTab = 0;
// //   final List<Map<String, dynamic>> _services = [
// //     {
// //       'service_name': 'Car Wash',
// //       'description': 'Complete exterior wash and interior cleaning',
// //       'price': 15.0,
// //       'status': 'Active',
// //     },
// //     {
// //       'service_name': 'Oil Change',
// //       'description': 'Engine oil and filter replacement',
// //       'price': 30.0,
// //       'status': 'Active',
// //     },
// //     {
// //       'service_name': 'Tire Rotation',
// //       'description': 'Rotating tires for even wear',
// //       'price': 20.0,
// //       'status': 'Inactive',
// //     },
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         automaticallyImplyLeading: false,
// //         centerTitle: true,
// //         title: Text(
// //           'Service Management',
// //           style: TextStyle(
// //             fontSize: 16.sp,
// //             fontWeight: FontWeight.w400,
// //             color: Colors.grey.shade800,
// //           ),
// //         ),
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: Icon(Iconsax.search_normal, size: 22.sp, color: Colors.grey.shade600),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () => _showNewServiceModal(context),
// //         backgroundColor: const Color(0xFF4361EE),
// //         child: const Icon(Iconsax.add, color: Colors.white),
// //       ),
// //       body: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 16.sp),
// //         child: Column(
// //           children: [
// //             // Filter Tabs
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
// //                   _buildTabItem('Active', 1),
// //                   _buildDivider(),
// //                   _buildTabItem('Inactive', 2),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(height: 16.h),

// //             // Stats Cards
// //             Row(
// //               children: [
// //                 _buildStatCard('Total', _services.length.toString(), const Color(0xFF4361EE)),
// //                 SizedBox(width: 12.w),
// //                 _buildStatCard('Active', 
// //                   _services.where((s) => s['status'] == 'Active').length.toString(), 
// //                   const Color(0xFF3A0CA3)),
// //                 SizedBox(width: 12.w),
// //                 _buildStatCard('Categories', '3', const Color(0xFF4CC9F0)),
// //               ],
// //             ),
// //             SizedBox(height: 24.h),

// //             // Service List
// //             Expanded(
// //               child: ListView.separated(
// //                 itemCount: _services.length,
// //                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
// //                 itemBuilder: (_, index) => _buildServiceCard(_services[index]),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildStatCard(String title, String value, Color color) {
// //     return Expanded(
// //       child: Container(
// //         height: 100.h,
// //         padding: EdgeInsets.all(16.sp),
// //         decoration: BoxDecoration(
// //           color: color.withOpacity(0.1),
// //           borderRadius: BorderRadius.circular(12.r),
// //           border: Border.all(color: color.withOpacity(0.3)),
// //         ),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               title,
// //               style: TextStyle(
// //                 fontSize: 12.sp,
// //                 color: Colors.grey.shade600,
// //               ),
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

// //   Widget _buildServiceCard(Map<String, dynamic> service) {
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
// //       child: Column(
// //         children: [
// //           Row(
// //             children: [
// //               Container(
// //                 width: 40.w,
// //                 height: 40.h,
// //                 decoration: BoxDecoration(
// //                   color: _getStatusColor(service['status']).withOpacity(0.1),
// //                   borderRadius: BorderRadius.circular(8.r),
// //                 ),
// //                 child: Center(
// //                   child: Icon(
// //                     Iconsax.setting,
// //                     size: 20.sp,
// //                     color: _getStatusColor(service['status']),
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(width: 12.w),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       service['service_name'],
// //                       style: TextStyle(
// //                         fontSize: 14.sp,
// //                         fontWeight: FontWeight.w600,
// //                         color: Colors.grey.shade800,
// //                       ),
// //                     ),
// //                     SizedBox(height: 4.h),
// //                     Text(
// //                       service['description'],
// //                       style: TextStyle(
// //                         fontSize: 12.sp,
// //                         color: Colors.grey.shade600,
// //                       ),
// //                       maxLines: 2,
// //                       overflow: TextOverflow.ellipsis,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Column(
// //                 crossAxisAlignment: CrossAxisAlignment.end,
// //                 children: [
// //                   Text(
// //                     '\$${service['price'].toStringAsFixed(2)}',
// //                     style: TextStyle(
// //                       fontSize: 14.sp,
// //                       fontWeight: FontWeight.w600,
// //                       color: Colors.grey.shade800,
// //                     ),
// //                   ),
// //                   SizedBox(height: 4.h),
// //                   Container(
// //                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
// //                     decoration: BoxDecoration(
// //                       color: _getStatusColor(service['status']).withOpacity(0.1),
// //                       borderRadius: BorderRadius.circular(4.r),
// //                     ),
// //                     child: Text(
// //                       service['status'],
// //                       style: TextStyle(
// //                         fontSize: 10.sp,
// //                         color: _getStatusColor(service['status']),
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //           SizedBox(height: 12.h),
// //           Divider(color: Colors.grey.shade200),
// //           SizedBox(height: 12.h),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Row(
// //                 children: [
// //                   Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade500),
// //                   SizedBox(width: 4.w),
// //                   Text(
// //                     'Service',
// //                     style: TextStyle(
// //                       fontSize: 12.sp,
// //                       color: Colors.grey.shade600,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Color _getStatusColor(String status) {
// //     switch (status) {
// //       case 'Active':
// //         return const Color(0xFF66BB6A);
// //       case 'Inactive':
// //         return const Color(0xFFEF5350);
// //       default:
// //         return Colors.grey;
// //     }
// //   }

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
// //                 color: isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDivider() {
// //     return Container(
// //       width: 1.w,
// //       height: 20.h,
// //       color: Colors.grey.shade200,
// //     );
// //   }

// //   void _showNewServiceModal(BuildContext context) {
// //     final TextEditingController nameController = TextEditingController();
// //     final TextEditingController descController = TextEditingController();
// //     final TextEditingController priceController = TextEditingController();
// //     String status = 'Active';

// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.white,
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
// //       ),
// //       builder: (context) => Padding(
// //         padding: EdgeInsets.only(
// //           bottom: MediaQuery.of(context).viewInsets.bottom,
// //           left: 16.w,
// //           right: 16.w,
// //           top: 24.h,
// //         ),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Text(
// //               'New Service',
// //               style: TextStyle(
// //                 fontSize: 18.sp,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //             SizedBox(height: 24.h),
// //             TextFormField(
// //               controller: nameController,
// //               decoration: InputDecoration(
// //                 labelText: 'Service Name',
// //                 prefixIcon: Icon(Iconsax.setting, size: 18.sp),
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12.r),
// //                   borderSide: BorderSide(color: Colors.grey.shade300),
// //                 ),
// //               ),
// //             ),
// //             SizedBox(height: 16.h),
// //             TextFormField(
// //               controller: descController,
// //               decoration: InputDecoration(
// //                 labelText: 'Description',
// //                 prefixIcon: Icon(Iconsax.note_text, size: 18.sp),
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12.r),
// //                   borderSide: BorderSide(color: Colors.grey.shade300),
// //                 ),
// //               ),
// //               maxLines: 2,
// //             ),
// //             SizedBox(height: 16.h),
// //             TextFormField(
// //               controller: priceController,
// //               keyboardType: TextInputType.number,
// //               decoration: InputDecoration(
// //                 labelText: 'Price',
// //                 prefixIcon: Icon(Iconsax.dollar_circle, size: 18.sp),
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12.r),
// //                   borderSide: BorderSide(color: Colors.grey.shade300),
// //                 ),
// //               ),
// //             ),
// //             SizedBox(height: 16.h),
// //             DropdownButtonFormField(
// //               decoration: InputDecoration(
// //                 labelText: 'Status',
// //                 prefixIcon: Icon(Iconsax.activity, size: 18.sp),
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12.r),
// //                   borderSide: BorderSide(color: Colors.grey.shade300),
// //                 ),
// //               ),
// //               value: status,
// //               items: ['Active', 'Inactive'].map((String value) {
// //                 return DropdownMenuItem(
// //                   value: value,
// //                   child: Text(value),
// //                 );
// //               }).toList(),
// //               onChanged: (value) {
// //                 status = value.toString();
// //               },
// //             ),
// //             SizedBox(height: 24.h),
// //             SizedBox(
// //               width: double.infinity,
// //               height: 48.h,
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFF4361EE),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(12.r),
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   if (nameController.text.isNotEmpty && 
// //                       descController.text.isNotEmpty && 
// //                       priceController.text.isNotEmpty) {
// //                     setState(() {
// //                       _services.add({
// //                         'service_name': nameController.text,
// //                         'description': descController.text,
// //                         'price': double.tryParse(priceController.text) ?? 0.0,
// //                         'status': status,
// //                       });
// //                     });
// //                     Navigator.pop(context);
// //                   }
// //                 },
// //                 child: Text(
// //                   'Add Service',
// //                   style: TextStyle(fontSize: 14.sp),
// //                 ),
// //               ),
// //             ),
// //             SizedBox(height: 16.h),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }



// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/services/services_api.dart';


// class ServiceManagementScreen extends StatefulWidget {
//   const ServiceManagementScreen({super.key});

//   @override
//   State<ServiceManagementScreen> createState() => _ServiceManagementScreenState();
// }

// class _ServiceManagementScreenState extends State<ServiceManagementScreen> {
//   int _currentTab = 0;
//   List<Map<String, dynamic>> _services = [];
//   final ServicesApi _servicesApi = ServicesApi();
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadServices();
//   }

//   Future<void> _loadServices() async {
//     try {
//       setState(() => _isLoading = true);
//       final services = await _servicesApi.getAllServices();
//       setState(() {
//         _services = services;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() => _isLoading = false);
//       _showErrorSnackbar(e.toString());
//     }
//   }

//   void _showErrorSnackbar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//       ),
//     );
//   }

//   // ... (keep all your existing UI builder methods)

//     @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         centerTitle: true,
//         title: Text(
//           'Service Management',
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
//         onPressed: () => _showNewServiceModal(context),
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
//                 _buildStatCard('Total', _services.length.toString(), const Color(0xFF4361EE)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Active', 
//                   _services.where((s) => s['status'] == 'Active').length.toString(), 
//                   const Color(0xFF3A0CA3)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Categories', '3', const Color(0xFF4CC9F0)),
//               ],
//             ),
//             SizedBox(height: 24.h),

//             // Service List
//             Expanded(
//               child: ListView.separated(
//                 itemCount: _services.length,
//                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                 itemBuilder: (_, index) => _buildServiceCard(_services[index]),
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

//   Widget _buildServiceCard(Map<String, dynamic> service) {
//     return Container(
//       padding: EdgeInsets.all(16.sp),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40.w,
//                 height: 40.h,
//                 decoration: BoxDecoration(
//                   color: _getStatusColor(service['status']).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: Center(
//                   child: Icon(
//                     Iconsax.setting,
//                     size: 20.sp,
//                     color: _getStatusColor(service['status']),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       service['service_name'],
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       service['description'],
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     '\$${service['price'].toStringAsFixed(2)}',
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey.shade800,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                     decoration: BoxDecoration(
//                       color: _getStatusColor(service['status']).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(4.r),
//                     ),
//                     child: Text(
//                       service['status'],
//                       style: TextStyle(
//                         fontSize: 10.sp,
//                         color: _getStatusColor(service['status']),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           SizedBox(height: 12.h),
//           Divider(color: Colors.grey.shade200),
//           SizedBox(height: 12.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade500),
//                   SizedBox(width: 4.w),
//                   Text(
//                     'Service',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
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


//   void _showNewServiceModal(BuildContext context) {
//     final TextEditingController nameController = TextEditingController();
//     final TextEditingController descController = TextEditingController();
//     final TextEditingController priceController = TextEditingController();
//     String status = 'Active';

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//       ),
//       builder: (context) => Padding(
//         padding: EdgeInsets.only(
//           bottom: MediaQuery.of(context).viewInsets.bottom,
//           left: 16.w,
//           right: 16.w,
//           top: 24.h,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'New Service',
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             SizedBox(height: 24.h),
//             TextFormField(
//               controller: nameController,
//               decoration: InputDecoration(
//                 labelText: 'Service Name',
//                 prefixIcon: Icon(Iconsax.setting, size: 18.sp),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16.h),
//             TextFormField(
//               controller: descController,
//               decoration: InputDecoration(
//                 labelText: 'Description',
//                 prefixIcon: Icon(Iconsax.note_text, size: 18.sp),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//               maxLines: 2,
//             ),
//             SizedBox(height: 16.h),
//             TextFormField(
//               controller: priceController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//                 labelText: 'Price',
//                 prefixIcon: Icon(Iconsax.dollar_circle, size: 18.sp),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16.h),
//             DropdownButtonFormField(
//               decoration: InputDecoration(
//                 labelText: 'Status',
//                 prefixIcon: Icon(Iconsax.activity, size: 18.sp),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//               ),
//               value: status,
//               items: ['Active', 'Inactive'].map((String value) {
//                 return DropdownMenuItem(
//                   value: value,
//                   child: Text(value),
//                 );
//               }).toList(),
//               onChanged: (value) {
//                 status = value.toString();
//               },
//             ),
//             SizedBox(height: 24.h),
//             SizedBox(
//               width: double.infinity,
//               height: 48.h,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF4361EE),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                 ),
//                 onPressed: () async {
//                   if (nameController.text.isNotEmpty && 
//                       descController.text.isNotEmpty && 
//                       priceController.text.isNotEmpty) {
//                     try {
//                       final newService = {
//                         'service_name': nameController.text,
//                         'description': descController.text,
//                         'price': double.tryParse(priceController.text) ?? 0.0,
//                         'status': status,
//                       };
                      
//                       await _servicesApi.createService(newService);
//                       await _loadServices(); // Refresh the list
//                       if (mounted) Navigator.pop(context);
//                     } catch (e) {
//                       if (mounted) _showErrorSnackbar(e.toString());
//                     }
//                   }
//                 },
//                 child: Text(
//                   'Add Service',
//                   style: TextStyle(fontSize: 14.sp),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16.h),
//           ],
//         ),
//       ),
//     );
//   }
// }