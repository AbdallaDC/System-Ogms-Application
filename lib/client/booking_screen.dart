import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
 Future<void> _cancelBooking(String bookingId) async {
    try {
      setState(() => _isLoading = true);
      final success = await MyBookingsServiceApi().cancelBooking(bookingId);
      if (success) {
        await _fetchBookings(); // Refresh the bookings list
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Booking cancelled successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to cancel booking")),
        );
      }
    } catch (e) {
      debugPrint("Cancel booking error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("An error occurred")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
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
  child: Column(
    children: [
      // Status badge at top (now full width)
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: statusColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: statusColor.withOpacity(0.3),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
         
            SizedBox(width: 8.w),
            Text(
              booking.status?.capitalize() ?? '',
              style: TextStyle(
                fontSize: 13.sp,
                color: statusColor,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 16.h),

      // Action buttons row
      Row(
        children: [
          if (isPending) // Cancel button with animation
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                child: ElevatedButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    showDialog(
                      context: context,
                      builder: (context) => Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.warning_2,
                                size: 48.w,
                                color: Colors.orange,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Confirm Cancellation",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "This action cannot be undone. Are you sure?",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      style: OutlinedButton.styleFrom(
                                        padding: EdgeInsets.symmetric(vertical: 14.h),
                                        side: BorderSide(
                                          color: Colors.grey.shade300,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                      ),
                                      child: Text(
                                        "Go Back",
                                        style: TextStyle(
                                          color: Colors.grey.shade800,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16.w),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        Navigator.pop(context);
                                        await _cancelBooking(booking.id ?? '');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red.shade400,
                                        padding: EdgeInsets.symmetric(vertical: 14.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: const Text(
                                        "Confirm",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red.shade400,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(
                        color: Colors.red.shade100,
                        width: 1.5,
                      ),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.trash, size: 18.w),
                      SizedBox(width: 8.w),
                      Text(
                        "Cancel Booking",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (isPending) SizedBox(width: 12.w),

          // Feedback button with improved disabled state
          Expanded(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isPending ? 0.6 : 1.0,
              child: ElevatedButton(
                onPressed: isPending
                    ? null
                    : () async {
                        HapticFeedback.selectionClick();
                        final exists = await FeedbackService()
                            .feedbackExists(booking.id ?? '');
                        if (exists) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              content: Row(
                                children: [
                                  Icon(Iconsax.info_circle, color: Colors.white),
                                  SizedBox(width: 8.w),
                                  Text('Feedback already submitted'),
                                ],
                              ),
                              backgroundColor: Colors.blue.shade500,
                            ),
                          );
                          return;
                        }
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                                FeedbackScreen(bookingId: booking.id ?? ''),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              return SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.5),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              );
                            },
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPending
                      ? Colors.grey.shade100
                      : const Color(0xFF1976D2).withOpacity(0.1),
                  foregroundColor: isPending
                      ? Colors.grey
                      : const Color(0xFF1976D2),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: BorderSide(
                      color: isPending
                          ? Colors.grey.shade200
                          : const Color(0xFF1976D2).withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: Colors.grey.shade100,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.message_text, size: 18.w),
                    SizedBox(width: 8.w),
                    Text(
                      "Give Feedback",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  ),
),
          //   Padding(
          //   padding: EdgeInsets.all(16.w),
          //   child: Row(
          //     children: [
          //       if (isPending) // Show Cancel button only for pending bookings
          //         Expanded(
          //           child: OutlinedButton(
          //             onPressed: () {
          //               showDialog(
          //                 context: context,
          //                 builder: (context) => AlertDialog(
          //                   title: const Text("Confirm Cancellation"),
          //                   content: const Text(
          //                       "Are you sure you want to cancel this booking?"),
          //                   actions: [
          //                     TextButton(
          //                       onPressed: () => Navigator.pop(context),
          //                       child: const Text("No"),
          //                     ),
          //                     TextButton(
          //                       onPressed: () {
          //                         Navigator.pop(context);
          //                         _cancelBooking(booking.id ?? '');
          //                       },
          //                       child: const Text("Yes"),
          //                     ),
          //                   ],
          //                 ),
          //               );
          //             },
          //             style: OutlinedButton.styleFrom(
          //               padding: EdgeInsets.symmetric(vertical: 12.h),
          //               side: BorderSide(
          //                 color: Colors.red.shade400,
          //                 width: 0.5,
          //               ),
          //               shape: RoundedRectangleBorder(
          //                 borderRadius: BorderRadius.circular(8.r),
          //               ),
          //             ),
          //             child: Text(
          //               'Cancel',
          //               style: TextStyle(
          //                 fontSize: 12.sp,
          //                 letterSpacing: 0.5,
          //                 color: Colors.red.shade400,
          //                 fontWeight: FontWeight.w400,
          //               ),
          //             ),
          //           ),
          //         ),
          //       if (isPending) SizedBox(width: 12.w),
                
          //       // Feedback button
          //       Expanded(
          //         child: OutlinedButton(
          //           onPressed: isPending
          //               ? null
          //               : () async {
          //                   final exists = await FeedbackService()
          //                       .feedbackExists(booking.id ?? '');
          //                   if (exists) {
          //                     ScaffoldMessenger.of(context).showSnackBar(
          //                       const SnackBar(
          //                         content: Text('Feedback already submitted'),
          //                       ),
          //                     );
          //                     return;
          //                   }
          //                   Navigator.push(context, MaterialPageRoute(builder: (context) => FeedbackScreen(bookingId: booking.id ?? '')));
                          
          //                 },
          //           style: OutlinedButton.styleFrom(
          //             padding: EdgeInsets.symmetric(vertical: 12.h),
          //             side: BorderSide(
          //               color: isPending
          //                   ? Colors.grey.shade300
          //                   : const Color(0xFF1976D2),
          //               width: 0.5,
          //             ),
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(8.r),
          //             ),
          //           ),
          //           child: Text(
          //             'Give Feedback',
          //             style: TextStyle(
          //               fontSize: 12.sp,
          //               letterSpacing: 0.5,
          //               color: isPending ? Colors.grey : const Color(0xFF1976D2),
          //               fontWeight: FontWeight.w400,
          //             ),
          //           ),
          //         ),
          //       ),
          //       SizedBox(width: 12.w),
                
          //       // Status badge
          //       Expanded(
          //         child: Container(
          //           padding: EdgeInsets.symmetric(
          //             horizontal: 10.w,
          //             vertical: 12.h,
          //           ),
          //           decoration: BoxDecoration(
          //             color: statusColor.withOpacity(0.1),
          //             borderRadius: BorderRadius.circular(8.r),
          //             border: Border.all(
          //               color: statusColor.withOpacity(0.3),
          //               width: 0.5,
          //             ),
          //           ),
          //           child: Center(
          //             child: Text(
          //               booking.status?.capitalize() ?? '',
          //               style: TextStyle(
          //                 fontSize: 12.sp,
          //                 color: statusColor,
          //                 fontWeight: FontWeight.w400,
          //                 letterSpacing: 1,
          //               ),
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
      
    
    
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
