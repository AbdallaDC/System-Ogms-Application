
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/widgets/appcolors.dart';

class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //title: Text("Cleint Portal"),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              Text(
                'Good Morning, Azez!',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
  height: 100,
  width: 400,
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary.withOpacity(0.9),
        AppColors.primary.withBlue(50).withOpacity(0.9),
      ],
    ),
    borderRadius: BorderRadius.circular(10),
    border: Border.all(
      color: Colors.white.withOpacity(0.2),
      width: 1,
    ),
  ),
  child: Stack(
    children: [
      // Subtle pattern overlay
      Positioned.fill(
        child: Opacity(
          opacity: 0.05,
          child: CustomPaint(
            painter: _DottedPatternPainter(),
          ),
        ),
      ),
      // Content
      Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Premium Service",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 2,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Exclusive benefits for you",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            Icon(
              Iconsax.crown1,
              color: Colors.white,
              size: 30,
            ),
          ],
        ),
      ),
    ],
  ),
),
              SizedBox(height: 24.h),
              Text(
                'Here\'s what\'s happening with your vehicles',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 15.h),
              
              // Quick Stats
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatCard('Active Bookings', '3', const Color(0xFF4361EE)),
                    SizedBox(width: 12.w),
                    _buildStatCard('Total Services', '12', const Color(0xFF3A0CA3)),
                    SizedBox(width: 12.w),
                    _buildStatCard('Upcoming', '2', const Color(0xFF4CC9F0)),
                  ],
                ),
              ),

              SizedBox(height: 24.h),
              
              // Quick Actions
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.6,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                children: [
                  _buildActionCard(
                    icon: Iconsax.calendar_add,
                    title: 'Book New Service',
                    color: const Color(0xFF4361EE),
                    onTap: () {},
                  ),
                  _buildActionCard(
                    icon: Iconsax.car,
                    title: 'View My Vehicles',
                    color: const Color(0xFF3A0CA3),
                    onTap: () {},
                  ),
                  _buildActionCard(
                    icon: Iconsax.message,
                    title: 'Submit Feedback',
                    color: const Color(0xFF4CC9F0),
                    onTap: () {},
                  ),
                  _buildActionCard(
                    icon: Iconsax.calendar_tick,
                    title: 'Appointments',
                    color: const Color(0xFF66BB6A),
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              
              // Recent Activity
              Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              _buildRecentActivityCard(
                title: 'Oil Change Completed',
                date: 'Today, 10:30 AM',
                vehicle: 'Toyota Corolla',
              ),
              SizedBox(height: 12.h),
              _buildRecentActivityCard(
                title: 'Tire Rotation Scheduled',
                date: 'Tomorrow, 2:00 PM',
                vehicle: 'Honda Civic',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildStatCard(String title, String value, Color color) {
  
Widget _buildStatCard(String title, String value, Color color) {
  return Container(
    height: 100.h,
    padding: EdgeInsets.all(16.sp),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: color.withOpacity(0.3)),
    ),
    child: Column(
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
  );
}

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28.sp, color: color),
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivityCard({
    required String title,
    required String date,
    required String vehicle,
  }) {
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
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFF4361EE).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: Icon(
                Iconsax.activity,
                size: 20.sp,
                color: const Color(0xFF4361EE),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '$date • $vehicle',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DottedPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    const spacing = 15.0;
    final rows = (size.height / spacing).ceil();
    final cols = (size.width / spacing).ceil();

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        final x = j * spacing + (i % 2 == 0 ? 0 : spacing / 2);
        final y = i * spacing;
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}