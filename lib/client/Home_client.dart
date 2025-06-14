
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/client/feedback.dart';
import 'package:online_garage_management_system/client/history_services.dart';
import 'package:online_garage_management_system/client/inventory_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, child) {
        return MaterialApp(
          title: 'Client Dashboard',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFFF8FAFD),
          ),
          home: const ClientHomeScreen(),
        );
      },
    );
  }
}

class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8FAFD),
        elevation: 0,
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: Icon(Iconsax.menu_1, size: 24.sp),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
        ),
      ),
      backgroundColor: const Color(0xFFF8FAFD),
      drawer: _buildAppDrawer(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Customer Name",
                          style: TextStyle(
                            fontSize: 18.sp, letterSpacing: 1,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFFE0E5EC),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Iconsax.profile_circle,
                        color: Color(0xFF1976D2),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                // Promo Banner
                Container(
                  width: double.infinity,
                  height: 150.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Special Offer!",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Get on your next service booking",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: Text(
                          "Book Now",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1976D2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),

                // Stats Cards
                Row(
                  children: [
                    _buildStatCard("Total Bookings", "4", Iconsax.clipboard),
                    SizedBox(width: 12.w),
                    _buildStatCard("Upcoming", "1", Iconsax.calendar_1),
                  ],
                ),
                SizedBox(height: 24.h),

                // Quick Actions
                Text(
                  "Quick Actions",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400, letterSpacing: 1,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 16.h),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  children: [
                    _buildQuickButton("Service History", Iconsax.clock, () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HistoryServicesScreen(),
                        ),
                      );
                    }),
                    _buildQuickButton("Notifications", Iconsax.notification, () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()));
                    }),
                    _buildQuickButton("Support", Iconsax.message_question, () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen()));
                    }),
                    _buildQuickButton("Feedback", Iconsax.chart, () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FeedbackScreen(bookingId: ''),
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Container(
      padding: EdgeInsets.only(
        top: 50.h,
        bottom: 20.h,
        left: 20.w,
        right: 125.w,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1976D2), const Color(0xFF2196F3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 32.sp,
              color: const Color(0xFF1976D2),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Abdiaziiz',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'cabdiii@gexample.com',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppDrawer(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          _buildDrawerHeader(),
          // Navigation Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              children: [
                _buildDrawerItem(
                  icon: Iconsax.home,
                  title: "Dashboard",
                  isSelected: true,
                  onTap: () => Navigator.pop(context),
                ),
            
                SizedBox(height: 7.h),
                _buildDrawerItem(
                  icon: Iconsax.box,
                  title: "Inventory",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ClientInventoryScreen()));
                  },
                ),
                SizedBox(height: 7.h),
                _buildDrawerItem(
                  icon: Iconsax.transaction_minus,
                  title: "Transaction",
                  onTap: () => _navigateTo(context, "/inventory"),
                ),
                SizedBox(height: 6.h),
                _buildDrawerItem(
                  icon: Iconsax.card,
                  title: "Payments",
                  onTap: () {
                  
                  },
                ),

                Divider(height: 32.h, indent: 24.w, endIndent: 24.w),
                _buildDrawerItem(
                  icon: Iconsax.setting,
                  title: "Settings",
                  onTap: () => _navigateTo(context, "/settings"),
                ),
                _buildDrawerItem(
                  icon: Iconsax.logout,
                  title: "Logout",
                  onTap: () => _logout(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 1.r,
              offset: Offset(0, 1.h),
            ),
          ],
          border: Border.all(
            color: const Color(0xFFE0E5EC).withOpacity(0.7),
            width: 0.5,
          ),
        ),
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1976D2).withOpacity(0.15),
                    const Color(0xFF1976D2).withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(icon, color: const Color(0xFF1976D2), size: 24.sp),
            ),
            SizedBox(width: 5.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: Colors.grey[600],
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickButton(String label, IconData icon, VoidCallback ontap) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 1.r,
              offset: Offset(0, 1.h),
            ),
          ],
          border: Border.all(
            color: const Color(0xFFE0E5EC).withOpacity(0.7),
            width: 0.8,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52.w,
              height: 52.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF1976D2).withOpacity(0.15),
                    const Color(0xFF1976D2).withOpacity(0.05),
                  ],
                  center: Alignment.topLeft,
                  radius: 0.8,
                ),
              ),
              child: Icon(icon, size: 26.sp, color: const Color(0xFF1976D2)),
            ),
            SizedBox(height: 0.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                letterSpacing: 1,
                color: Colors.black.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        size: 25.sp,
        color: isSelected ? const Color(0xFF1976D2) : Colors.grey[600],
      ),

      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp, // Smaller font size
          fontWeight: FontWeight.w400, // Lighter font weight
          color:
              isSelected
                  ? const Color(0xFF1976D2)
                  : Colors.grey[600], // Lighter text color
          letterSpacing: 0.1, // Tighter letter spacing
        ),
      ),
      trailing:
          isSelected
              ? Icon(
                Icons.chevron_right,
                size: 16.sp,
                color: const Color(0xFF1976D2),
              )
              : null,
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
      minLeadingWidth: 24.w,
      dense: true,
      visualDensity: VisualDensity.compact,
    );
  }

  void _navigateTo(BuildContext context, String route) {
    Navigator.pop(context);
    // Implement your navigation logic
    // Navigator.pushNamed(context, route);
    print("Navigating to: $route");
  }

  void _logout(BuildContext context) {
    Navigator.pop(context);
    // Implement logout logic
    print("User logged out");
  }
}
