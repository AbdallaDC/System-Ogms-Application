

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/services/auth_services.dart';


class ClientProfileScreen extends StatelessWidget {
  final AuthServices authServices = AuthServices();

   ClientProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    try {
      // Show a confirmation dialog before logging out
      final shouldLogout = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Log Out'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Log Out', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );

      if (shouldLogout == true) {
        // Show loading indicator
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CircularProgressIndicator()),
        );

        // Perform logout
        await authServices.logout();

        // Close loading indicator
        if (context.mounted) Navigator.pop(context);

        // Navigate to login screen
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/login', // Replace with your login route
            (route) => false,
          );
        }
      }
    } catch (e) {
      // Close loading indicator if still open
      if (context.mounted) Navigator.pop(context);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Logout failed: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 24.h),
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                      image: DecorationImage(
                        image: NetworkImage('https://via.placeholder.com/150'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF4361EE),
                        border: Border.all(color: Colors.white, width: 2.w),
                      ),
                      child: Center(
                        child: Icon(
                          Iconsax.camera,
                          size: 16.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Abdiaziiz A.kadir',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Azez.abdi@gmail.com',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 24.h),
            
            // Profile Sections
            _buildProfileSection(
              title: 'Personal Information',
              children: [
                _buildProfileItem(
                  icon: Iconsax.user,
                  title: 'Name',
                  value: 'Abdiaziiz A.kadir',
                  onTap: () {},
                ),
                _buildProfileItem(
                  icon: Iconsax.sms,
                  title: 'Email',
                  value: 'azeez.abdi@gmail.com',
                  onTap: () {},
                ),
                _buildProfileItem(
                  icon: Iconsax.call,
                  title: 'Phone',
                  value: '+252613963612',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 24.h),
            
            _buildProfileSection(
              title: 'Security',
              children: [
                _buildProfileItem(
                  icon: Iconsax.lock,
                  title: 'Change Password',
                  value: '••••••••',
                  onTap: () {},
                ),
                _buildProfileItem(
                  icon: Iconsax.shield,
                  title: 'Privacy Settings',
                  value: '',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 24.h),
            
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red.shade400),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () => _logout(context), // Call the logout function
                child: Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.red.shade400,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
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
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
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
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, size: 20.sp, color: Colors.grey.shade600),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          color: Colors.grey.shade800,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(width: 8.w),
          Icon(Iconsax.arrow_right_3, size: 16.sp, color: Colors.grey.shade600),
        ],
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
    );
  }
}