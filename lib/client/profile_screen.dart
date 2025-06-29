import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconly/iconly.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/auth/login_screen.dart';
import 'package:online_garage_management_system/client/change_password_screen.dart';
import 'package:online_garage_management_system/client/update_profile.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ClientProfileScreen extends StatefulWidget {
  ClientProfileScreen({super.key});

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  final AuthServices authServices = AuthServices();
  String userName = 'User';
  String userEmail = 'user@example.com';
  String userPhone = '0000000000';

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user_data');
    if (userJson != null) {
      final user = jsonDecode(userJson);
      setState(() {
        userName = user['name'] ?? 'User';
        userEmail = user['email'] ?? 'user@example.com';
        userPhone = user['phone'] ?? 'N/A';
      });
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    final authService = AuthServices();
    await authService.logout();

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Widget build(BuildContext context) {
    final gradientColors = [const Color(0xFF1976D2), const Color(0xFF2196F3)];

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: CustomScrollView(
        slivers: [
          // SliverAppBar(
          //   expandedHeight: 180.h,
          //   flexibleSpace: FlexibleSpaceBar(
          //     background: Container(
          //       decoration: BoxDecoration(
          //         gradient: LinearGradient(
          //           colors: gradientColors,
          //           begin: Alignment.topLeft,
          //           end: Alignment.bottomRight,
          //         ),
          //       ),
          //       child: Center(
          //         child: Column(
          //           mainAxisAlignment: MainAxisAlignment.center,
          //           children: [
          //             SizedBox(height: kToolbarHeight),
          //             _buildProfileAvatar(),
          //             SizedBox(height: 16.h),
          //             _buildProfileName(),
          //           ],
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          SliverAppBar(
  expandedHeight: 180.h,
  flexibleSpace: FlexibleSpaceBar(
    background: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: kToolbarHeight),
            _buildProfileAvatar(context),
            SizedBox(height: 16.h),
            _buildProfileName(),
          ],
        ),
      ),
    ),
  ),
),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildProfileSection(
                  title: 'Personal Information',
                  children: [
                    _buildProfileItem(
                      onTap: () {},
                      icon: Iconsax.user,
                      title: 'Name',
                      value: userName,
                      gradient: gradientColors,
                    ),
                    _buildProfileItem(
                      onTap: () {},
                      icon: Iconsax.sms,
                      title: 'Email',
                      value: userEmail,
                      gradient: gradientColors,
                    ),
                    _buildProfileItem(
                      onTap: () {},
                      icon: Iconsax.call,
                      title: 'Phone',
                      value: userPhone,
                      gradient: gradientColors,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                _buildProfileSection(
                  title: 'Security',
                  children: [
                    _buildProfileItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChangePasswordScreen(),
                          ),
                        );
                      },
                      icon: Iconsax.lock,
                      title: 'Change Password',
                      value: '••••••••',
                      gradient: gradientColors,
                    ),
                   
                  ],
                ),
                SizedBox(height: 32.h),
                _buildLogoutButton(context, gradientColors),
                SizedBox(height: 24.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildProfileAvatar() {
  //   return Stack(
  //     alignment: Alignment.center,
  //     children: [
  //       Container(
  //         width: 60.w,
  //         height: 60.h,
  //         decoration: BoxDecoration(
  //           shape: BoxShape.circle,
  //           border: Border.all(
  //             color: Colors.white.withOpacity(0.8),
  //             width: 2.w,
  //           ),
  //         ),
  //         child: Icon(IconlyLight.profile, color: Colors.white),
  //       ),
  //     ],
  //   );
  // }
  Widget _buildProfileAvatar(BuildContext context) {
  return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.center,
    children: [
      Container(
        width: 70.w,
        height: 70.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.8),
            width: 2.w,
          ),
        ),
        child: Icon(IconlyLight.profile, color: Colors.white, size: 36.sp),
      ),
      Positioned(
        bottom: -4.h,
        right: -4.w,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => UpdateProfileScreen()),
            );
          },
          child: Container(
            width: 26.w,
            height: 26.h,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Icon(Iconsax.edit, size: 14.sp, color: Colors.black),
          ),
        ),
      ),
    ],
  );
}


  Widget _buildProfileName() {
    return Column(
      children: [
        Text(
          userName,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          userEmail,
          style: TextStyle(
            fontSize: 10.sp,
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
            letterSpacing: 0.8,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
    required List<Color> gradient,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap, // Handle item tap
        splashColor: gradient[0].withOpacity(0.1),
        highlightColor: gradient[1].withOpacity(0.05),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: ListTile(
            leading: Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, size: 18.sp, color: Colors.white),
            ),
            title: Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Colors.grey.shade800,
                letterSpacing: 0.5,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  Iconsax.arrow_right_3,
                  size: 16.sp,
                  color: Colors.grey.shade500,
                ),
              ],
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
            minLeadingWidth: 24.w,
          ),
        ),
      ),
    );
  }

  //   Widget _buildLogoutButton(BuildContext context, List<Color> gradient) {
  //     return SizedBox(
  //       width: double.infinity,
  //       child: AnimatedContainer(
  //         duration: const Duration(milliseconds: 300),
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(12.r),
  //           gradient: LinearGradient(
  //             colors: [Colors.red.shade400, Colors.red.shade500],
  //           ),
  //         ),
  //         child: Material(
  //           color: Colors.transparent,
  //           child: InkWell(
  //             borderRadius: BorderRadius.circular(12.r),
  //             onTap: () {},
  //             child: Padding(
  //               padding: EdgeInsets.symmetric(vertical: 14.h),
  //               child: Center(
  //                 child: Text(
  //                   'Log Out',
  //                   style: TextStyle(
  //                     fontSize: 14.sp,
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.w500,
  //                     letterSpacing: 0.5,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   }
  // }
  Widget _buildLogoutButton(BuildContext context, List<Color> gradient) {
    return SizedBox(
      width: double.infinity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          gradient: LinearGradient(
            colors: [Colors.red.shade400, Colors.red.shade500],
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12.r),
            onTap: () async {
              await _handleLogout(context); // <-- call logout logic
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              child: Center(
                child: Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
