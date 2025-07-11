import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/auth/login_screen.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _licenseController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _vehicleController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String _selectedRole = 'customer';

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            children: [
              SizedBox(height: 100.h),

              // Title with Gradient
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback:
                    (bounds) => const LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                      stops: [0, 1],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                child: Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),

              SizedBox(height: 8.h),

              // Subtitle
              Text(
                "Join our garage management system",
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w300,
                  color: Colors.grey.shade600,
                ),
              ),

              SizedBox(height: 48.h),

              Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Name Field
                        _buildTextField(
                          icon: Iconsax.user,
                          hintText: 'Full Name',
                          controller: _nameController,
                        ),

                        SizedBox(height: 20.h),

                        // Email Field
                        _buildTextField(
                          icon: Iconsax.sms,
                          hintText: 'Email',
                          controller: _emailController,
                        ),
                        SizedBox(height: 20.h),

                        // Email Field
                        _buildTextField(
                          icon: Iconsax.location,
                          hintText: 'address',
                          controller: _addressController,
                        ),

                        SizedBox(height: 20.h),
                        // _buildTextField(
                        //   icon: Iconsax.car,
                        //   hintText: 'license plate',
                        //   controller: _licenseController,
                        // ),
                        _buildTextField(
                          icon: Iconsax.car,
                          hintText: 'license plate',
                          controller: _licenseController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'License plate is required';
                            }
                            return null;
                          },
                        ),
                         SizedBox(height: 20.h),
                         _buildTextField(
                          icon: Iconsax.card_edit,
                          hintText: 'Vehicle Type',
                          controller: _vehicleController,
                        ),

                        SizedBox(height: 20.h),

                        // Phone Field
                        _buildTextField(
                          icon: Iconsax.call,
                          hintText: 'Phone Number',
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.isEmpty)
                              return 'Phone is required';
                            if (!RegExp(r'^\d{9,13}$').hasMatch(value))
                              return 'Enter valid phone number';
                            return null;
                          },
                        ),

                        SizedBox(height: 20.h),

                        _buildTextField(
                          icon: Iconsax.lock_1,
                          hintText: 'Password',
                          controller: _passwordController,
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.isEmpty)
                              return 'Password is required';
                            if (value.length < 6) return 'Minimum 6 characters';
                            return null;
                          },
                          obscureText: _obscurePassword,
                          onToggleObscure: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              // Register Button with Gradient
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
                  // In your register button onPressed:
                  onPressed:
                      _isLoading
                          ? null
                          : () async {
                            if (_formKey.currentState!.validate()) {
                              setState(() => _isLoading = true);

                              final authService = AuthServices();
                              final response = await authService.registerUser(
                                name: _nameController.text,
                                email: _emailController.text,
                                address: _addressController.text,
                                license: _licenseController.text,
                                vehicle: _vehicleController.text,
                                phone: _phoneController.text,
                                password: _passwordController.text,
                              );
                              setState(() => _isLoading = false);

                              if (response['success']) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(response['message'])),
                                );
                              }
                            }
                          },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child:
                      _isLoading
                          ? SizedBox(
                            height: 20.h,
                            width: 20.h,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : Text(
                            "Register",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1,
                              color: Colors.white,
                            ),
                          ),
                ),
              ),

              SizedBox(height: 24.h),

              // Already have an account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Login",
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

  Widget _buildTextField({
    required IconData icon,
    required String hintText,
    required TextEditingController controller,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleObscure,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? obscureText : false,
        keyboardType: keyboardType,
        validator: validator,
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
                  ? GestureDetector(
                    onTap: onToggleObscure,
                    child: Icon(
                      obscureText ? Iconsax.eye_slash : Iconsax.eye,
                      size: 18.sp,
                      color: Colors.grey.shade500,
                    ),
                  )
                  : null,
        ),
      ),
    );
  }
}
