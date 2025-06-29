import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/client/feedback.dart';
import 'package:online_garage_management_system/client/payment_screen.dart';
import 'package:online_garage_management_system/model/booking_model.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:online_garage_management_system/services/bookings_services.dart';
import 'package:online_garage_management_system/services/feedback_services.dart';

import 'package:skeletonizer/skeletonizer.dart';

// Extension to capitalize status text
extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }
}

class ClientBookingScreen extends StatefulWidget {
  
  const ClientBookingScreen({super.key});

  @override
  State<ClientBookingScreen> createState() => _ClientBookingScreenState();
}

class _ClientBookingScreenState extends State<ClientBookingScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchTerm = '';

  int _currentTab = 0;
  List<BookingModel> _allBookings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
  
    _fetchBookings();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchBookings() async {
    setState(() => _isLoading = true);
    try {
      _allBookings = await MyBookingsServiceApi().fetchMyBookings();
    } catch (e) {
      debugPrint("Booking fetch error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to load bookings")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  List<BookingModel> get _filteredBookings {
    List<BookingModel> bookings;

    switch (_currentTab) {
      case 1:
        bookings = _allBookings.where((b) => b.status == 'pending').toList();
        break;
      case 2:
        bookings = _allBookings.where((b) => b.status == 'completed').toList();
        break;
      case 3:
        bookings = _allBookings.where((b) => b.status == 'cancelled').toList();
        break;
      default:
        bookings = _allBookings;
    }

    if (_searchTerm.isNotEmpty) {
      bookings =
          bookings
              .where(
                (b) =>
                    (b.serviceName ?? '').toLowerCase().contains(
                      _searchTerm.toLowerCase(),
                    ) ||
                    (b.bookingDate ?? '').toLowerCase().contains(
                      _searchTerm.toLowerCase(),
                    ),
              )
              .toList();
    }

    return bookings;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'My Bookings',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w300,
            color: Colors.grey.shade800,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
       
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            SizedBox(height: 20.h),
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

            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search by date or service...",
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 14.sp,
                ),
                prefixIcon: Icon(
                  Iconsax.search_normal,
                  size: 20.sp,
                  color: Colors.grey.shade500,
                ),
                filled: true,
                fillColor: Colors.grey.shade100.withOpacity(0.8),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.blue.shade300,
                    width: 1.5.w,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 14.h,
                ),
                isDense: true,
              ),
              style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade800),
              onChanged: (value) {
                // Debounce the search to make it smoother
                Future.delayed(const Duration(milliseconds: 300), () {
                  if (_searchController.text == value) {
                    setState(() {
                      _searchTerm = value;
                    });
                  }
                });
              },
              cursorColor: Colors.blue.shade400,
              cursorWidth: 1.5.w,
            ),
            SizedBox(height: 12.h),

            Expanded(
              child: Skeletonizer(
                enabled: _filteredBookings.isEmpty,
                child:
                    _filteredBookings.isEmpty
                        ? ListView.builder(
                          itemCount: 4,
                          itemBuilder:
                              (_, __) => Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: Container(
                                  height: 110.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                ),
                              ),
                        )
                        : ListView.separated(
                          itemCount: _filteredBookings.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.h),
                          itemBuilder:
                              (_, index) =>
                                  _buildBookingCard(_filteredBookings[index]),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(BookingModel booking) {
    final statusColor = _getStatusColor(booking.status ?? '');
    final isPending = booking.status?.toLowerCase() == 'pending';

    return GestureDetector(
      onTap: () async {
        final userData = await AuthServices().getUserData();
        final userId = userData?['_id'];
        if (userId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => PaymentScreen(
                    bookingId: booking.id ?? '',
                    userId: userId,
                    serviceId: booking.serviceId ?? '',
                    itemPrice: 1.0,
                    labourFee: 1.0,
                  ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Please login to continue"),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with date
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Container(
                    width: 36.w,
                    height: 36.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                    ),
                    child: Icon(
                      Iconsax.calendar_1,
                      size: 18.w,
                      color: const Color(0xFF1976D2),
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
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Iconsax.setting_2,
                        size: 16.w,
                        color: Colors.grey.shade600,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'Service: ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          booking.serviceName ?? 'N/A',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
               
                ],
              ),
            ),
            // Action Buttons
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final exists = await FeedbackService().feedbackExists(
                          booking.id ?? '',
                        );
                        if (exists) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Feedback already submitted'),
                            ),
                          );
                          return;
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    FeedbackScreen(bookingId: booking.id ?? ''),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        side: BorderSide(
                          color:
                              isPending
                                  ? Colors.grey.shade300
                                  : const Color(0xFF1976D2),
                          width: 0.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Give Feedback',
                        style: TextStyle(
                          fontSize: 12.sp,
                          letterSpacing: 0.5,
                          color:
                              isPending ? Colors.grey : const Color(0xFF1976D2),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: statusColor.withOpacity(0.3),
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          booking.status?.capitalize() ?? '',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: statusColor,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFFFA726);
      case 'completed':
        return const Color(0xFF3A0CA3);
      case 'cancelled':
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
          margin: EdgeInsets.symmetric(
            horizontal: 2.w,
          ), // Add small horizontal margin
          decoration: BoxDecoration(
            gradient:
                isSelected
                    ? const LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                    : null,
            borderRadius: BorderRadius.circular(6.r),
            border:
                isSelected
                    ? null
                    : Border.all(color: Colors.grey.shade300, width: 0.5),
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.w300 : FontWeight.w300,
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1.w, height: 20.h, color: Colors.grey.shade200);
  }
}
