// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';

// class BillingInvoicingScreen extends StatefulWidget {
//   const BillingInvoicingScreen({super.key});

//   @override
//   State<BillingInvoicingScreen> createState() => _BillingInvoicingScreenState();
// }

// class _BillingInvoicingScreenState extends State<BillingInvoicingScreen> {
//   int _currentTab = 0;
//   final List<Map<String, dynamic>> _invoices = [
//     {
//       'id': 'INV-2023-001',
//       'customer': 'John Smith',
//       'date': '2023-05-15',
//       'amount': 20.0,
//       'status': 'Paid',
//       'vehicle': 'Toyota Camry (ABC-123)',
//     },
//     {
//       'id': 'INV-2023-002',
//       'customer': 'Sarah Johnson',
//       'date': '2023-06-20', 
//       'amount': 10.0,
//       'status': 'Pending',
//       'vehicle': 'Honda Civic (XYZ-789)',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         automaticallyImplyLeading: false,
//         title: Text(
//           'Billing & Invoicing',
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
//         onPressed: () => _showCreateInvoiceModal(context),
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
//                   _buildTabItem('Paid', 1),
//                   _buildDivider(),
//                   _buildTabItem('Pending', 2),
//                   _buildDivider(),
//                   _buildTabItem('Overdue', 3),
//                 ],
//               ),
//             ),
//             SizedBox(height: 16.h),

//             // Stats Cards
//             Row(
//               children: [
//                 _buildStatCard('Total', '\$${_calculateTotal().toStringAsFixed(2)}', const Color(0xFF4361EE)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Pending', '\$${_calculatePending().toStringAsFixed(2)}', const Color(0xFF3A0CA3)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Invoices', _invoices.length.toString(), const Color(0xFF4CC9F0)),
//               ],
//             ),
//             SizedBox(height: 24.h),

//             // Invoice List
//             Expanded(
//               child: ListView.separated(
//                 itemCount: _invoices.length,
//                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                 itemBuilder: (_, index) => _buildInvoiceCard(_invoices[index]),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   double _calculateTotal() {
//     return _invoices.fold<double>(0, (sum, invoice) => sum + (invoice['amount'] as double));
//   }

//   double _calculatePending() {
//     return _invoices
//         .where((invoice) => invoice['status'] == 'Pending')
//         .fold<double>(0, (sum, invoice) => sum + (invoice['amount'] as double));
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

//   Widget _buildInvoiceCard(Map<String, dynamic> invoice) {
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
//                   color: _getStatusColor(invoice['status']).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: Center(
//                   child: Icon(
//                     Iconsax.receipt,
//                     size: 20.sp,
//                     color: _getStatusColor(invoice['status']),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       invoice['id'],
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       invoice['customer'],
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     '\$${invoice['amount'].toStringAsFixed(2)}',
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.grey.shade800,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                     decoration: BoxDecoration(
//                       color: _getStatusColor(invoice['status']).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(4.r),
//                     ),
//                     child: Text(
//                       invoice['status'],
//                       style: TextStyle(
//                         fontSize: 10.sp,
//                         color: _getStatusColor(invoice['status']),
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
//                   Icon(Iconsax.calendar, size: 14.sp, color: Colors.grey.shade500),
//                   SizedBox(width: 4.w),
//                   Text(
//                     invoice['date'],
//                     style: TextStyle(
//                       fontSize: 11.sp,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Icon(Iconsax.car, size: 14.sp, color: Colors.grey.shade500),
//                   SizedBox(width: 4.w),
//                   Text(
//                     invoice['vehicle'],
//                     style: TextStyle(
//                       fontSize: 11.sp,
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
//       case 'Paid':
//         return const Color(0xFF66BB6A);
//       case 'Pending':
//         return const Color(0xFFFFA726);
//       case 'Overdue':
//         return const Color(0xFFEF5350);
//       default:
//         return Colors.grey;
//     }
//   }

//   void _showCreateInvoiceModal(BuildContext context) {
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
//               'Create New Invoice',
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             SizedBox(height: 24.h),
//             _buildFormField('Customer', Iconsax.user),
//             SizedBox(height: 16.h),
//             _buildFormField('Vehicle', Iconsax.car),
//             SizedBox(height: 16.h),
//             _buildFormField('Services', Iconsax.setting),
//             SizedBox(height: 16.h),
//             _buildFormField('Amount', Iconsax.dollar_circle),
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
//                 onPressed: () {
//                   Navigator.pop(context);
//                   // Add invoice creation logic
//                 },
//                 child: Text(
//                   'Generate Invoice',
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

//   Widget _buildFormField(String label, IconData icon) {
//     return TextFormField(
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, size: 18.sp),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12.r),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//       ),
//     );
//   }
// }