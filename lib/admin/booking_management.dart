// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';

// class BookingManagementScreen extends StatefulWidget {
//   const BookingManagementScreen({super.key});

//   @override
//   State<BookingManagementScreen> createState() => _BookingManagementScreenState();
// }

// class _BookingManagementScreenState extends State<BookingManagementScreen> {
//   int _currentTab = 0;
//   final List<Map<String, dynamic>> _bookings = [
//     {
//       'id': 'BK-2023-001',
//       'customer': 'John Smith',
//       'vehicle': 'Toyota Camry (ABC-123)',
//       'date': '2023-06-15',
//       'time': '10:30 AM',
//       'service': 'Oil Change',
//       'status': 'Confirmed',
//     },
//     {
//       'id': 'BK-2023-002',
//       'customer': 'Sarah Johnson',
//       'vehicle': 'Honda Civic (XYZ-789)',
//       'date': '2023-06-16',
//       'time': '2:00 PM',
//       'service': 'Brake Inspection',
//       'status': 'Pending',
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
//           'Booking Management',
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
//         onPressed: () => _showNewBookingModal(context),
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
//                   _buildTabItem('Today', 1),
//                   _buildDivider(),
//                   _buildTabItem('Upcoming', 2),
//                   _buildDivider(),
//                   _buildTabItem('Completed', 3),
//                 ],
//               ),
//             ),
//             SizedBox(height: 16.h),

//             // Stats Cards (Equal Size)
//             Row(
//               children: [
//                 _buildStatCard('Total', _bookings.length.toString(), const Color(0xFF4361EE)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Today', '3', const Color(0xFF3A0CA3)),
//                 SizedBox(width: 12.w),
//                 _buildStatCard('Pending', '2', const Color(0xFF4CC9F0)),
//               ],
//             ),
//             SizedBox(height: 24.h),

//             // Booking List
//             Expanded(
//               child: ListView.separated(
//                 itemCount: _bookings.length,
//                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                 itemBuilder: (_, index) => _buildBookingCard(_bookings[index]),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Consistent Stat Cards (Same as your other screens)
//   Widget _buildStatCard(String title, String value, Color color) {
//     return Expanded(
//       child: Container(
//         height: 100.h, // Fixed height for all cards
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

//   Widget _buildBookingCard(Map<String, dynamic> booking) {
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
//                   color: _getStatusColor(booking['status']).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: Center(
//                   child: Icon(
//                     Iconsax.calendar,
//                     size: 20.sp,
//                     color: _getStatusColor(booking['status']),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       booking['service'],
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       booking['customer'],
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
//                     booking['date'],
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.grey.shade800,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                     decoration: BoxDecoration(
//                       color: _getStatusColor(booking['status']).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(4.r),
//                     ),
//                     child: Text(
//                       booking['status'],
//                       style: TextStyle(
//                         fontSize: 10.sp,
//                         color: _getStatusColor(booking['status']),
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
//                   Icon(Iconsax.clock, size: 14.sp, color: Colors.grey.shade500),
//                   SizedBox(width: 4.w),
//                   Text(
//                     booking['time'],
//                     style: TextStyle(
//                       fontSize: 12.sp,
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
//                     booking['vehicle'],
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
//       case 'Confirmed':
//         return const Color(0xFF66BB6A);
//       case 'Pending':
//         return const Color(0xFFFFA726);
//       case 'Cancelled':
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

//   void _showNewBookingModal(BuildContext context) {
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
//               'New Booking',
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
//             _buildFormField('Service', Iconsax.setting),
//             SizedBox(height: 16.h),
//             Row(
//               children: [
//                 Expanded(child: _buildFormField('Date', Iconsax.calendar)),
//                 SizedBox(width: 12.w),
//                 Expanded(child: _buildFormField('Time', Iconsax.clock)),
//               ],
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
//                 onPressed: () {
//                   Navigator.pop(context);
//                   // Add booking logic
//                 },
//                 child: Text(
//                   'Confirm Booking',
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


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class BookingManagementScreen extends StatefulWidget {
  const BookingManagementScreen({super.key});

  @override
  State<BookingManagementScreen> createState() => _BookingManagementScreenState();
}

class _BookingManagementScreenState extends State<BookingManagementScreen> {
  int _currentTab = 0;
  final List<Map<String, dynamic>> _bookings = [
    {
      'user_id': '682c55f672c471b51a60acf9',
      'vehicle_id': '682c8a861a7f3289607dd746',
      'service_ids': ['682c71c1be032c4c1fc1d8e4', '682c70d7be032c4c1fc1d8d7'],
      'booking_date': '2025-05-20',
      'status': 'Confirmed',
      'user_name': 'Abdiaziiz', // Additional display field
      'vehicle_info': 'Toyota Corolla', // Additional display field
      'services': 'Oil Change, Tire Rotation', // Additional display field
    },
    {
      'user_id': '682c55f672c471b51a60acf9',
      'vehicle_id': '682c8a861a7f3289607dd747',
      'service_ids': ['682c71c1be032c4c1fc1d8e5'],
      'booking_date': '2025-05-21',
      'status': 'Pending',
      'user_name': 'Abukar',
      'vehicle_info': 'Honda Civic',
      'services': 'Brake Inspection',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Booking Management',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade800,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Iconsax.search_normal, size: 22.sp, color: Colors.grey.shade600),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewBookingModal(context),
        backgroundColor: const Color(0xFF4361EE),
        child: const Icon(Iconsax.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            // Filter Tabs
            Container(
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  _buildTabItem('All', 0),
                  _buildDivider(),
                  _buildTabItem('Today', 1),
                  _buildDivider(),
                  _buildTabItem('Upcoming', 2),
                  _buildDivider(),
                  _buildTabItem('Completed', 3),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Stats Cards
            Row(
              children: [
                _buildStatCard('Total', _bookings.length.toString(), const Color(0xFF4361EE)),
                SizedBox(width: 12.w),
                _buildStatCard(
                  'Today', 
                  _bookings.where((b) => b['booking_date'] == _getTodayDate()).length.toString(), 
                  const Color(0xFF3A0CA3),
                ),
                SizedBox(width: 12.w),
                _buildStatCard('Pending', 
                  _bookings.where((b) => b['status'] == 'Pending').length.toString(), 
                  const Color(0xFF4CC9F0)),
              ],
            ),
            SizedBox(height: 24.h),

            // Booking List
            Expanded(
              child: ListView.separated(
                itemCount: _bookings.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, index) => _buildBookingCard(_bookings[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        height: 100.h,
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(Map<String, dynamic> booking) {
    return Container(
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: _getStatusColor(booking['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    Iconsax.calendar,
                    size: 20.sp,
                    color: _getStatusColor(booking['status']),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking['user_name'],
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      booking['vehicle_info'],
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    booking['booking_date'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: _getStatusColor(booking['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      booking['status'],
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: _getStatusColor(booking['status']),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Services: ${booking['services']}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Confirmed':
        return const Color(0xFF66BB6A);
      case 'Pending':
        return const Color(0xFFFFA726);
      case 'Cancelled':
        return const Color(0xFFEF5350);
      default:
        return Colors.grey;
    }
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _currentTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4361EE).withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1.w,
      height: 20.h,
      color: Colors.grey.shade200,
    );
  }

  String _getTodayDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  void _showNewBookingModal(BuildContext context) {
    final TextEditingController userIdController = TextEditingController();
    final TextEditingController vehicleIdController = TextEditingController();
    final TextEditingController serviceIdsController = TextEditingController();
    final TextEditingController dateController = TextEditingController();
    String status = 'Pending';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.w,
          right: 16.w,
          top: 24.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'New Booking',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 24.h),
            TextFormField(
              controller: userIdController,
              decoration: InputDecoration(
                labelText: 'User ID',
                prefixIcon: Icon(Iconsax.user, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: vehicleIdController,
              decoration: InputDecoration(
                labelText: 'Vehicle ID',
                prefixIcon: Icon(Iconsax.car, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: serviceIdsController,
              decoration: InputDecoration(
                labelText: 'Service IDs (comma separated)',
                prefixIcon: Icon(Iconsax.setting, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: dateController,
              decoration: InputDecoration(
                labelText: 'Booking Date (YYYY-MM-DD)',
                prefixIcon: Icon(Iconsax.calendar, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Status',
                prefixIcon: Icon(Iconsax.activity, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              value: status,
              items: ['Pending', 'Confirmed', 'Cancelled'].map((String value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                status = value.toString();
              },
            ),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4361EE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  if (userIdController.text.isNotEmpty &&
                      vehicleIdController.text.isNotEmpty &&
                      serviceIdsController.text.isNotEmpty &&
                      dateController.text.isNotEmpty) {
                    setState(() {
                      _bookings.add({
                        'user_id': userIdController.text,
                        'vehicle_id': vehicleIdController.text,
                        'service_ids': serviceIdsController.text.split(',').map((e) => e.trim()).toList(),
                        'booking_date': dateController.text,
                        'status': status,
                        'user_name': 'New User', // You would fetch this from your data
                        'vehicle_info': 'New Vehicle', // You would fetch this from your data
                        'services': 'New Services', // You would fetch this from your data
                      });
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  'Create Booking',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}