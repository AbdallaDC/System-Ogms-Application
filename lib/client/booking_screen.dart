
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/booking_model.dart';
import 'package:online_garage_management_system/services/bookings_services.dart';

class ClientBookingsScreen extends StatefulWidget {
  const ClientBookingsScreen({super.key});

  @override
  State<ClientBookingsScreen> createState() => _ClientBookingsScreenState();
}

class _ClientBookingsScreenState extends State<ClientBookingsScreen> {
  int _currentTab = 0;
  List<BookingModel> _bookings = [];
  bool _isLoading = true;

  // final List<Map<String, dynamic>> _bookings = [
  //   {
  //     'id': 'BK-001',
  //     'date': '2023-06-15',
  //     'time': '10:30 AM',
  //     'vehicle': 'Toyota Corolla (ABC-123)',
  //     'services': 'Oil Change, Tire Rotation',
  //     'status': 'Confirmed',
  //   },
  //   {
  //     'id': 'BK-002',
  //     'date': '2023-06-16',
  //     'time': '2:00 PM',
  //     'vehicle': 'Honda Civic (XYZ-789)',
  //     'services': 'Brake Inspection',
  //     'status': 'Pending',
  //   },
  //    {
  //     'id': 'BK-002',
  //     'date': '2023-06-16',
  //     'time': '2:00 PM',
  //     'vehicle': 'Honda Civic (XYZ-789)',
  //     'services': 'Brake Inspection',
  //     'status': 'Pending',
  //   },
  //    {
  //     'id': 'BK-002',
  //     'date': '2023-06-16',
  //     'time': '2:00 PM',
  //     'vehicle': 'Honda Civic (XYZ-789)',
  //     'services': 'Brake Inspection',
  //     'status': 'Pending',
  //   },
  // ];
@override
void initState() {
  super.initState();
  _fetchBookings();
}

void _fetchBookings() async {
  try {
    final bookings = await MyBookingsService().fetchMyBookings();
    setState(() {
      _bookings = bookings;
      _isLoading = false;
    });
  } catch (e) {
    setState(() {
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: ${e.toString()}')),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'My Bookings',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w300, letterSpacing: 0.5,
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            SizedBox(height: 20,),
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
                  _buildTabItem('Upcoming', 1),
                  _buildDivider(),
                  _buildTabItem('Completed', 2),
                  _buildDivider(),
                  _buildTabItem('Cancelled', 3),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            // Booking List
            Expanded(
  child: ListView.separated(
    itemCount: _bookings.length,
    separatorBuilder: (_, __) => SizedBox(height: 12.h),
    itemBuilder: (_, index) => _buildBookingCard(_bookings[index]),
  ),
)

            // Expanded(
            //   child: ListView.separated(
            //     itemCount: _bookings.length,
            //     separatorBuilder: (_, __) => SizedBox(height: 12.h),
            //     itemBuilder: (_, index) => _buildBookingCard(_bookings[index]),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // Widget _buildBookingCard(Map<String, dynamic> booking) {
  //   return Container(
  //     padding: EdgeInsets.all(16.sp),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(12.r),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.grey.withOpacity(0.05),
  //           blurRadius: 10,
  //           offset: const Offset(0, 4),
  //         ),
  //       ],
  //       border: Border.all(color: Colors.grey.shade200),
  //     ),
  //     child: Column(
  //       children: [
  //         Row(
  //           children: [
  //             Container(
  //               width: 40.w,
  //               height: 40.h,
  //               decoration: BoxDecoration(
  //                 color: _getStatusColor(booking['status']).withOpacity(0.1),
  //                 borderRadius: BorderRadius.circular(8.r),
  //               ),
  //               child: Center(
  //                 child: Icon(
  //                   Iconsax.calendar,
  //                   size: 20.sp,
  //                   color: _getStatusColor(booking['status']),
  //                 ),
  //               ),
  //             ),
  //             SizedBox(width: 12.w),
  //             Expanded(
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Text(
  //                     '${booking['date']} • ${booking['time']}',
  //                     style: TextStyle(
  //                       fontSize: 14.sp,
  //                       fontWeight: FontWeight.w600,
  //                       color: Colors.grey.shade800,
  //                     ),
  //                   ),
  //                   SizedBox(height: 4.h),
  //                   Text(
  //                     booking['vehicle'],
  //                     style: TextStyle(
  //                       fontSize: 12.sp,
  //                       color: Colors.grey.shade600,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //             Container(
  //               padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
  //               decoration: BoxDecoration(
  //                 color: _getStatusColor(booking['status']).withOpacity(0.1),
  //                 borderRadius: BorderRadius.circular(4.r),
  //               ),
  //               child: Text(
  //                 booking['status'],
  //                 style: TextStyle(
  //                   fontSize: 10.sp,
  //                   color: _getStatusColor(booking['status']),
  //                   fontWeight: FontWeight.w500,
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 12.h),
  //         Divider(color: Colors.grey.shade200),
  //         SizedBox(height: 12.h),
  //         Row(
  //           children: [
  //             Icon(Iconsax.setting, size: 14.sp, color: Colors.grey.shade500),
  //             SizedBox(width: 4.w),
  //             Expanded(
  //               child: Text(
  //                 booking['services'],
  //                 style: TextStyle(
  //                   fontSize: 12.sp,
  //                   color: Colors.grey.shade600,
  //                 ),
  //               ),
  //             ),
  //             if (booking['status'] == 'Pending' || booking['status'] == 'Confirmed')
  //               TextButton(
  //                 onPressed: () => _showCancelDialog(booking['id']),
  //                 child: Text(
  //                   'Cancel',
  //                   style: TextStyle(
  //                     fontSize: 12.sp,
  //                     color: const Color(0xFFEF5350),
  //                   ),
  //                 ),
  //               ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildBookingCard(BookingModel booking) {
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
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Icon(
                  Iconsax.calendar,
                  size: 20.sp,
                  color: Colors.blue,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking.bookingDate ?? '',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Vehicle ID: ${booking.vehicleId ?? "N/A"}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                'Active', // Optional: Hardcoded or update later
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Divider(color: Colors.grey.shade200),
        SizedBox(height: 12.h),
        Row(
          children: [
            Icon(Iconsax.setting, size: 14.sp, color: Colors.grey.shade500),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                'Services: ${booking.serviceIds?.join(', ') ?? "None"}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                ),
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
      case 'Completed':
        return const Color(0xFF3A0CA3);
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

  void _showCancelDialog(String bookingId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Booking'),
        content: Text('Are you sure you want to cancel this booking?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Booking cancelled')),
              );
            },
            child: Text('Yes', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
