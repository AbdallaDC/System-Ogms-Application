

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/admin/dashboard%20.dart';
// import 'package:online_garage_management_system/auth/register_screen.dart';
// import 'package:online_garage_management_system/client/Home_client.dart';
// import 'package:online_garage_management_system/client/client_navigation.dart';
// import 'package:online_garage_management_system/services/auth_services.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 32.w),
//           child: Column(
//             children: [
//               SizedBox(height: 170.h),
//               ShaderMask(
//                 blendMode: BlendMode.srcIn,
//                 shaderCallback: (bounds) => const LinearGradient(
//                   colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
//                   stops: [0, 1],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ).createShader(bounds),
//                 child: Text(
//                   "GaragePro",
//                   style: TextStyle(
//                     fontSize: 36.sp,
//                     fontWeight: FontWeight.w800,
//                     letterSpacing: 1.2,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               Text(
//                 "Management System",
//                 style: TextStyle(
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.grey.shade600,
//                 ),
//               ),
//               SizedBox(height: 48.h),
//               _buildTextField(
//                 icon: Iconsax.sms,
//                 hintText: 'Email',
//                 isPassword: false,
//                 controller: _emailController,
//               ),
//               SizedBox(height: 20.h),
//               _buildTextField(
//                 icon: Iconsax.lock_1,
//                 hintText: 'Password',
//                 isPassword: true,
//                 controller: _passwordController,
//               ),
//               SizedBox(height: 12.h),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 8.w),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 20.w,
//                           height: 20.h,
//                           child: Checkbox(
//                             value: true,
//                             onChanged: (value) {},
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(4.r),
//                             ),
//                             fillColor: MaterialStateProperty.resolveWith<Color>(
//                               (Set<MaterialState> states) {
//                                 return const Color(0xFF4361EE);
//                               },
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 8.w),
//                         Text(
//                           "Remember me",
//                           style: TextStyle(
//                             fontSize: 12.sp,
//                             color: Colors.grey.shade600,
//                           ),
//                         ),
//                       ],
//                     ),
//                     TextButton(
//                       onPressed: () {},
//                       child: Text(
//                         "Forgot Password?",
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           color: const Color(0xFF4361EE),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 24.h),
//               Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12.r),
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: ElevatedButton(
//                   onPressed: _isLoading
//                       ? null
//                       : () async {
//                           setState(() => _isLoading = true);
//                           final response = await AuthServices().loginUser(
//                             email: _emailController.text,
//                             password: _passwordController.text,
//                           );
//                           setState(() => _isLoading = false);
//                           if (response['success']) {
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const ClientNavigation(),
//                               ),
//                             );
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text("Login failed. Check credentials."),
//                               ),
//                             );
//                           }
//                         },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.transparent,
//                     shadowColor: Colors.transparent,
//                     padding: EdgeInsets.symmetric(vertical: 16.h),
//                     minimumSize: Size(double.infinity, 50.h),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12.r),
//                     ),
//                   ),
//                   child: _isLoading
//                       ? SizedBox(
//                           height: 20.h,
//                           width: 20.h,
//                           child: const CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.white,
//                           ),
//                         )
//                       : Text(
//                           "Login",
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w400,
//                             letterSpacing: 1,
//                             color: Colors.white,
//                           ),
//                         ),
//                 ),
//               ),
//               SizedBox(height: 32.h),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Divider(
//                       color: Colors.grey.shade300,
//                       thickness: 1,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 12.w),
//                     child: Text(
//                       "Or continue with",
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade500,
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: Divider(
//                       color: Colors.grey.shade300,
//                       thickness: 1,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 24.h),
//               SizedBox(height: 40.h),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Don't have an account? ",
//                     style: TextStyle(
//                       fontSize: 13.sp,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>  RegisterScreen(),
//                         ),
//                       );
//                     },
//                     child: Text(
//                       "Sign up",
//                       style: TextStyle(
//                         fontSize: 13.sp,
//                         color: const Color(0xFF4361EE),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 40.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required IconData icon,
//     required String hintText,
//     required bool isPassword,
//     required TextEditingController controller,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: isPassword,
//         style: TextStyle(fontSize: 14.sp),
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, size: 18.sp, color: Colors.grey.shade500),
//           hintText: hintText,
//           hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey.shade400),
//           filled: true,
//           fillColor: Colors.white,
//           contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12.r),
//             borderSide: BorderSide.none,
//           ),
//           suffixIcon: isPassword
//               ? Icon(Iconsax.eye_slash, size: 18.sp, color: Colors.grey.shade500)
//               : null,
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:online_garage_management_system/auth/register_screen.dart';
import 'package:online_garage_management_system/client/client_navigation.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final storage = const FlutterSecureStorage();

  bool _isLoading = false;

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
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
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
              _buildTextField(
                icon: Iconsax.lock_1,
                hintText: 'Password',
                isPassword: true,
                controller: _passwordController,
              ),
              SizedBox(height: 24.h),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4361EE), Color(0xFF3A0CA3)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20.h,
                          width: 20.h,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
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
                    style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>  RegisterScreen()),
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
    setState(() => _isLoading = true);

    final response = await AuthServices().loginUser(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    setState(() => _isLoading = false);

    if (response['success']) {
      final token = response['token'];
      await storage.write(key: 'token', value: token);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ClientNavigation()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login failed. Check your credentials.")),
      );
    }
  }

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
        obscureText: isPassword,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 18.sp, color: Colors.grey.shade500),
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey.shade400),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          suffixIcon: isPassword
              ? Icon(Iconsax.eye_slash, size: 18.sp, color: Colors.grey.shade500)
              : null,
        ),
      ),
    );
  }
}
