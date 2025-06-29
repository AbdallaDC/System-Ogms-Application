import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF1976D2);
    final secondaryColor = const Color(0xFF2196F3);
    final bgColor = Colors.grey.shade50;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('About', style: TextStyle(color: Colors.white),),

        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 0,
      
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // App Icon
              Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Iconsax.information,
                    size: 48.w,
                    color: primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // App Info
              Text(
                'Online Garage Management System',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w300,
                  color: Colors.grey.shade800,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 4.h),
              Text(
                'Version 1.0.0',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: secondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 32.h),

              // Description
              Text(
                'System Overview',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'This comprehensive system enables clients to manage vehicle service bookings, track maintenance history, and receive real-time updates. Mechanics can efficiently track and complete assigned work orders with streamlined workflows.',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),

              // Developer Info
            
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Iconsax.people,
                    size: 20.w,
                    color: secondaryColor,
                  ),
                  SizedBox(width: 8.w),
                
                ],
              ),
              SizedBox(height: 40.h),

              // Footer
              Divider(color: Colors.grey.shade300, height: 1),
              SizedBox(height: 16.h),
              Text(
                '© 2025 All Rights Reserved',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade500,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Made with ❤️ in Somalia',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}