
import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UpdateProfileScreen extends StatefulWidget {
  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _licenseController = TextEditingController();
  final _vehicleController = TextEditingController(); 
  final _passwordController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString('user_data');
    if (userData != null) {
      final user = jsonDecode(userData);
      setState(() {
        _nameController.text = user['name'] ?? '';
        _emailController.text = user['email'] ?? '';
        _phoneController.text = user['phone'] ?? '';
        _addressController.text = user['address'] ?? '';
        _licenseController.text = user['license'] ?? '';
      });
    }
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType inputType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: TextField(
            controller: controller,
            keyboardType: inputType,
            obscureText: label.toLowerCase() == 'password',
            style: TextStyle(fontSize: 14.sp, color: Colors.black87),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpdateButton(List<Color> gradient, BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
  setState(() => _isLoading = true);

  final prefs = await SharedPreferences.getInstance();
  final userData = prefs.getString('user_data');

  if (userData == null) {
    setState(() => _isLoading = false);
    _showDialog(DialogType.error, "Error", "No user data found. Please log in again.");
    return;
  }

  final user = jsonDecode(userData);
  final userId = user['_id']?.toString() ?? '';
  
  if (userId.isEmpty) {
    setState(() => _isLoading = false);
    _showDialog(DialogType.error, "Error", "User ID is missing.");
    return;
  }

  try {
    final res = await AuthServices().updateUserProfile(
      userId: userId,
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      license: _licenseController.text.trim(),
      vehicleName: _vehicleController.text.trim(), // Add this line
      password: _passwordController.text.trim().isEmpty ? null : _passwordController.text.trim(),
    );

    setState(() => _isLoading = false);

    if (res['success'] == true) {
      await AuthServices().updateUserData({
        ...user,
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'address': _addressController.text.trim(),
        'license_palate': _licenseController.text.trim(),
        'vehicle_name': _vehicleController.text.trim(), // Add this line
      });

      _showDialog(DialogType.success, "Success", "Profile updated successfully!");
    } else {
      _showDialog(DialogType.error, "Failed", res['message'] ?? "Update failed");
    }
  } catch (e) {
    setState(() => _isLoading = false);
    _showDialog(DialogType.error, "Error", "An unexpected error occurred: $e");
  }
},
        // onPressed: () async {
        //   setState(() => _isLoading = true);

        //   final prefs = await SharedPreferences.getInstance();
        //   final userData = prefs.getString('user_data');

        //   if (userData == null) {
        //     setState(() => _isLoading = false);
        //     _showDialog(DialogType.error, "Error", "No user data found. Please log in again.");
        //     return;
        //   }

        //   final user = jsonDecode(userData);
        //   final userId = user['_id']?.toString() ?? '';
        //   if (userId.isEmpty) {
        //     setState(() => _isLoading = false);
        //     _showDialog(DialogType.error, "Error", "User ID is missing.");
        //     return;
        //   }

        //   final res = await AuthServices().updateUserProfile(
        //     userId: userId,
        //     name: _nameController.text.trim(),
        //     email: _emailController.text.trim(),
        //     phone: _phoneController.text.trim(),
        //     address: _addressController.text.trim(),
        //     license: _licenseController.text.trim(),
        //     password: _passwordController.text.trim().isEmpty ? null : _passwordController.text.trim(),
        //   );

        //   print("API RESPONSE: $res");

        //   setState(() => _isLoading = false);

        //   if (res['success'] == true) {
        //     await AuthServices().updateUserData({
        //       ...user,
        //       'name': _nameController.text.trim(),
        //       'email': _emailController.text.trim(),
        //       'phone': _phoneController.text.trim(),
        //       'address': _addressController.text.trim(),
        //       'license': _licenseController.text.trim(),
        //     });

        //     _showDialog(DialogType.success, "Success", "Profile updated successfully!");
        //   } else {
        //     _showDialog(DialogType.error, "Failed", res['message'] ?? "Update failed");
        //   }
        // },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ).copyWith(
          overlayColor: MaterialStateProperty.all(gradient[1].withOpacity(0.2)),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: gradient),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Container(
            alignment: Alignment.center,
            constraints: BoxConstraints(minHeight: 50.h),
            child: Text(
              'update profile',
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400, color: Colors.white, letterSpacing: 1),
            ),
          ),
        ),
      ),
    );
  }

  void _showDialog(DialogType type, String title, String message) {
    AwesomeDialog(
      context: context,
      dialogType: type,
      animType: AnimType.rightSlide,
      title: title,
      desc: message,
      btnOkOnPress: () {},
      btnOkColor: type == DialogType.success ? Colors.green : Colors.red,
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = [Color(0xFF1976D2), Color(0xFF2196F3)];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('update profile', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, color: Colors.black87)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Iconsax.arrow_left, size: 22.sp, color: Color(0xFF1976D2)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              _buildTextField(label: 'name', controller: _nameController),
              SizedBox(height: 16.h),
              _buildTextField(label: 'email', controller: _emailController, inputType: TextInputType.emailAddress),
              SizedBox(height: 16.h),
              _buildTextField(label: 'phone', controller: _phoneController, inputType: TextInputType.phone),
              SizedBox(height: 16.h),
              _buildTextField(label: 'address', controller: _addressController),
              SizedBox(height: 16.h),
              _buildTextField(label: 'license', controller: _licenseController),
              SizedBox(height: 16.h),
              _buildTextField(label: 'Vehicle Type', controller: _vehicleController),
              SizedBox(height: 16.h),
              _buildTextField(label: 'password', controller: _passwordController, inputType: TextInputType.visiblePassword),
              SizedBox(height: 32.h),
              _isLoading
                  ? Center(child: CircularProgressIndicator(strokeWidth: 2))
                  : _buildUpdateButton(gradientColors, context),
            ],
          ),
        ),
      ),
    );
  }
}
