import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:online_garage_management_system/auth/register_screen.dart';
import 'package:online_garage_management_system/client/client_navigation.dart';
import 'package:online_garage_management_system/mechanic/bottom_nav_assigned.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final storage = const FlutterSecureStorage();
  final List<String> _roles = ['Customer', 'Mechanic'];

  bool _isLoading = false;
  bool _isPasswordHidden = true;
  String? _selectedRole;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            children: [
              SizedBox(height: 170.h),
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback:
                    (bounds) => const LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                child: Text(
                  "GaragePro",
                  style: TextStyle(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Management System",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 48.h),
              _buildTextField(
                icon: Iconsax.sms,
                hintText: 'Email',
                isPassword: false,
                controller: _emailController,
              ),
              SizedBox(height: 20.h),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: _isPasswordHidden,
                  style: TextStyle(fontSize: 14.sp),
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Iconsax.lock_1,
                      size: 18.sp,
                      color: Colors.grey.shade500,
                    ),
                    hintText: 'Password',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade400,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 16.h,
                      horizontal: 16.w,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordHidden ? Iconsax.eye_slash : Iconsax.eye,
                        size: 18.sp,
                        color: Colors.grey.shade500,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordHidden = !_isPasswordHidden;
                        });
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical:3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Iconsax.profile_2user,
                      size: 18.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  
                  hint: Text(
                    'Select Role',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade400,
                    ),
                  ),
                  items:
                      _roles.map((role) {
                        return DropdownMenuItem(
                          value: role,
                          child: Text(role, style: TextStyle(fontSize: 14.sp)),
                        );
                      }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedRole = value;
                    });
                  },
                ),
              ),

              SizedBox(height: 24.h),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    disabledBackgroundColor: Colors.grey[400],
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                  ),
                  child:
                      _isLoading
                          ? SizedBox(
                            height: 24.h,
                            width: 24.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.white,
                            ),
                          )
                          : Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,
                              color: Colors.white,
                            ),
                          ),
                ),
              ),
              SizedBox(height: 40.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegisterScreen()),
                      );
                    },
                    child: Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xFF4361EE),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (_selectedRole == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please select a role.")));
      return;
    }

    setState(() => _isLoading = true);

    final response = await AuthServices().loginUser(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    setState(() => _isLoading = false);

    if (response['success']) {
      final token = response['token'];
      final user = response['user'];

      await storage.write(key: 'token', value: token);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_data', jsonEncode(user));

      // 🟡 Check if selected role matches user's actual role
      final actualRole =
          (user['role'] ?? user['userType'] ?? '').toString().toLowerCase();
      final selectedRole = _selectedRole!.toLowerCase();

      if (actualRole == selectedRole) {
        if (selectedRole == 'mechanic') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MechanicNavigation()),
          );
        } else if (selectedRole == 'customer') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ClientNavigation()),
          );
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Unsupported role.")));
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Selected role doesn't match your account role."),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login failed. Check your credentials.")),
      );
    }
  }

  // Future<void> _handleLogin() async {
  //   if (_selectedRole == null) {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text("Please select a role.")),
  //   );
  //   return;
  // }
  //   setState(() => _isLoading = true);

  //   final response = await AuthServices().loginUser(
  //     email: _emailController.text.trim(),
  //     password: _passwordController.text,
  //   );

  //   setState(() => _isLoading = false);

  //   if (response['success']) {
  //     final token = response['token'];
  //     final user = response['user'];

  //     await storage.write(key: 'token', value: token);
  //     final prefs = await SharedPreferences.getInstance();
  //     await prefs.setString('user_data', jsonEncode(user));

  //     // Navigate based on role or email
  //     final role =
  //         user['role'] ?? user['userType'] ?? ''; // Adjust as per your API

  //     if (role.toLowerCase() == 'mechanic') {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (_) => const MechanicNavigation()),
  //       );
  //     } else {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (_) => const ClientNavigation()),
  //       );
  //     }
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Login failed. Check your credentials.")),
  //     );
  //   }
  // }

  // Future<void> _handleLogin() async {
  //   setState(() => _isLoading = true);

  //   final response = await AuthServices().loginUser(
  //     email: _emailController.text.trim(),
  //     password: _passwordController.text,
  //   );

  //   setState(() => _isLoading = false);

  //   if (response['success']) {
  //     final token = response['token'];
  //     final user = response['user'];

  //     await storage.write(key: 'token', value: token);
  //     final prefs = await SharedPreferences.getInstance();
  // await prefs.setString('user_data', jsonEncode(user));

  //     // 👇 Check if email or name matches mechanic's identity
  //     if (user['email'] == 'aballa@example.com') {
  //       // Navigator.pushReplacementNamed(context, '/mechanic-home');
  //       // Navigator.push(
  //       //   context,
  //       //   MaterialPageRoute(builder: (context) => MechanicNavigation()),
  //       // );
  //     } else {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (_) => const ClientNavigation()),
  //       );
  //     }
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Login failed. Check your credentials.")),
  //     );
  //   }
  // }

  Widget _buildTextField({
    required IconData icon,
    required String hintText,
    required bool isPassword,
    required TextEditingController controller,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? _isPasswordHidden : false,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 18.sp, color: Colors.grey.shade500),
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey.shade400),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            vertical: 16.h,
            horizontal: 16.w,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          suffixIcon:
              isPassword
                  ? Icon(
                    Iconsax.eye_slash,
                    size: 18.sp,
                    color: Colors.grey.shade500,
                  )
                  : null,
        ),
      ),
    );
  }
}
