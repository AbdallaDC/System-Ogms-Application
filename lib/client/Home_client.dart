

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/client/feedback.dart';
import 'package:online_garage_management_system/client/history_services.dart';
import 'package:online_garage_management_system/client/inventory_screen.dart';
import 'package:online_garage_management_system/client/about_screen.dart';
import 'package:online_garage_management_system/client/services_screen.dart';
import 'package:online_garage_management_system/client/support_screen.dart';
import 'package:online_garage_management_system/services/bookings_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

class ClientHomeScreen extends StatefulWidget {
  const ClientHomeScreen({super.key});

  @override
  State<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends State<ClientHomeScreen> {
  late Future<Map<String, int>> _bookingStatsFuture;
  String userName = 'User';
  String userEmail = 'email@example.com';

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _bookingStatsFuture = MyBookingsServiceApi().fetchBookingStats();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user_data');
    if (userJson != null) {
      final user = jsonDecode(userJson);
      setState(() {
        userName = user['name'] ?? 'User';
        userEmail = user['email'] ?? 'email@example.com';
      });
    }
  }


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
                _buildWelcomeHeader(),
                SizedBox(height: 24.h),

                // Promo Banner
                _buildPromoBanner(),
                SizedBox(height: 24.h),

                // Stats Cards
                FutureBuilder<Map<String, int>>(
                  future: _bookingStatsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    }
                    return _buildStatsRow(snapshot.data!);
                  },
                ),
                SizedBox(height: 24.h),

                // Quick Actions Section
                _buildQuickActionsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Row(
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
              "Garage Management",
              style: TextStyle(
                fontSize: 18.sp,
                letterSpacing: 1,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
       
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Container(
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
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ClientServicesScreen()),
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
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
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(Map<String, int> data) {
    return Row(
      children: [
        _buildStatCard(
          "Total Bookings",
          data['total'].toString(),
          Iconsax.clipboard,
        ),
        SizedBox(width: 12.w),
        _buildStatCard(
          "Upcoming",
          data['upcoming'].toString(),
          Iconsax.calendar_1,
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(icon, color: Colors.white, size: 20.sp),
            ),
            SizedBox(width: 8.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  title.toLowerCase(),
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: Colors.grey.shade600,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          
          ],
        ),
        SizedBox(height: 16.h),
        Column(
          children: [
            _buildQuickActionItem(
              "Service History",
              "View your past service records",
              Iconsax.clock,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoryServicesScreen(),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            _buildQuickActionItem(
              "About Us",
              "Learn more about our services",
              Iconsax.info_circle,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              ),
            ),
            SizedBox(height: 12.h),
            _buildQuickActionItem(
              "Support",
              "Get help with any issues",
              Iconsax.message_question,
              () => showSupportBottomSheet(context),
            ),
            SizedBox(height: 12.h),
            _buildQuickActionItem(
              "Feedback",
              "Share your experience with us",
              Iconsax.chart,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FeedbackScreen(bookingId: ''),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionItem(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: const Color(0xFFE0E5EC).withOpacity(0.5),
            width: 1,
          ),
         
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                //shape: BoxShape.circle,
                borderRadius: BorderRadius.circular(13.r)
              ),
              child: Icon(icon, size: 24.sp, color: const Color(0xFF1976D2)),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      letterSpacing: 1
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey[600], 
                    letterSpacing: 0.5
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20.sp, color: Colors.grey[400]),
          ],
        ),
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
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClientInventoryScreen(),
                        ),
                      ),
                ),
                Divider(height: 32.h, indent: 24.w, endIndent: 24.w),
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

  Widget _buildDrawerHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.only(
        top: 90.h,
        bottom: 24.h,
        left: 20.w,
        right: 20.w,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 30.sp, color: Color(0xFF1976D2)),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  userEmail,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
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
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: isSelected ? const Color(0xFF1976D2) : Colors.grey[600],
          letterSpacing: 0.1,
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

  void _logout(BuildContext context) {
    Navigator.pop(context);
    // Implement logout logic
    print("User logged out");
  }
}
