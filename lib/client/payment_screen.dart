
// import 'package:awesome_dialog/awesome_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import 'package:iconsax/iconsax.dart';

// import 'package:online_garage_management_system/services/payment_services.dart';


// class PaymentScreen extends StatefulWidget {
//   final String bookingId;
//   final String userId;
//   final String serviceId;
//   final double itemPrice;
//   final double labourFee;

//   const PaymentScreen({
//     super.key,
//     required this.bookingId,
//     required this.userId,
//     required this.serviceId,
//     required this.itemPrice,
//     required this.labourFee,
//   });

//   @override
//   State<PaymentScreen> createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _phoneController = TextEditingController();
//   String _selectedMethod = 'evc';
//   bool _isLoading = false;

//   double get totalAmount => widget.itemPrice + widget.labourFee;

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     super.dispose();
//   }


// Future<void> _submitPayment() async {
//   if (!_formKey.currentState!.validate()) return;

//   setState(() => _isLoading = true);
//   final phone = _phoneController.text.trim();

//   try {
//     await PaymentService().makePayment(
//       bookingId: widget.bookingId,
//       phone: phone,
//       method: _selectedMethod,
//     );

//     if (!mounted) return;

//     AwesomeDialog(
//       context: context,
//       dialogType: DialogType.success,
//       title: 'Success',
//       desc: 'Payment completed successfully.',
//       btnOkOnPress: () => Navigator.pop(context, true),
//     ).show();

//   } catch (e) {
//     AwesomeDialog(
//       context: context,
//       dialogType: DialogType.error,
//       animType: AnimType.scale,
//       title: 'Payment Failed',
//       desc: e.toString().replaceAll('Exception:', '').trim(),
//       btnOkText: 'Try Again',
//       btnOkOnPress: () {},
//     ).show();
//   } finally {
//     if (mounted) setState(() => _isLoading = false);
//   }
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text('Complete Payment', style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14, letterSpacing: 1),),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(24.w),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                // _buildSummaryCard(),
//                 SizedBox(height: 32.h),
//                 _buildPhoneInput(),
//                 SizedBox(height: 24.h),
//                 Text("Evc"),
                
//                 SizedBox(height: 40.h),
//                 _buildSubmitButton(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }


//   Widget _buildRow(
//     String label,
//     double value, {
//     bool isBold = false,
//     Color? color,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: TextStyle(color: Colors.grey.shade600)),
//         Text(
//           '\$${value.toStringAsFixed(2)}',
//           style: TextStyle(
//             fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//             fontSize: isBold ? 16.sp : 14.sp,
//             color: color ?? Colors.black,
//           ),
//         ),
//       ],
//     );
//   }

// Widget _buildPhoneInput() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // Label with subtle animation
//       AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         child: Text(
//           'Mobile Number',
//           style: TextStyle(
//             fontWeight: FontWeight.w500,
//             fontSize: 14.sp,
//            color: Colors.grey.shade700,// Using your brand color
//             letterSpacing: 0.5,
//           ),
//         ),
//       ),
//       SizedBox(height: 8.h),
//       // Text field with modern styling
//       Focus(
//         onFocusChange: (hasFocus) {
//           // This triggers rebuild for focus animation
//           setState(() {});
//         },
//         child: TextFormField(
//           controller: _phoneController,
//           keyboardType: TextInputType.phone,
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//           decoration: InputDecoration(
//             hintText: '25261xxxxxxx',
//             hintStyle: TextStyle(
//               color: Colors.grey.shade400,
//               fontSize: 14.sp,
//             ),
//             prefixIcon: Container(
//               padding: EdgeInsets.all(14.w),
//               child: Icon(
//                 Iconsax.mobile,
//                 size: 20.w,
//                 color: Colors.grey.shade700,
//               ),
//             ),
//             filled: true,
//             fillColor: Colors.grey.shade50,
//             contentPadding: EdgeInsets.symmetric(
//               vertical: 16.h,
//               horizontal: 16.w,
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide.none,
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(
//                 color: Colors.grey.shade200,
//                 width: 1.5,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(
//                 color: const Color(0xFF1976D2), // Brand color
//                 width: 1.5,
//               ),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(
//                 color: Colors.red.shade400,
//                 width: 1.5,
//               ),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide(
//                 color: Colors.red.shade400,
//                 width: 1.5,
//               ),
//             ),
//             floatingLabelBehavior: FloatingLabelBehavior.never,
//           ),
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your mobile number';
//             }
//             if (!RegExp(r'^25261\d{7}$').hasMatch(value)) {
//               return 'Invalid format. Must be 25261 followed by 7 digits';
//             }
//             return null;
//           },
//         ),
//       ),
//       // Country code indicator with animation
//       AnimatedOpacity(
//         opacity: _phoneController.text.isEmpty ? 0.6 : 1.0,
//         duration: const Duration(milliseconds: 300),
//         child: Padding(
//           padding: EdgeInsets.only(top: 4.h),
//           child: Text(
//             'Somalia (+252)',
//             style: TextStyle(
//               fontSize: 12.sp,
//               color: Colors.grey.shade600,
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }


// Widget _buildSubmitButton() {
//   return Container(
//     width: double.infinity,
//     decoration: BoxDecoration(
//       gradient: const LinearGradient(
//         colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
//       ),
//       borderRadius: BorderRadius.circular(12.r),
     
//     ),
//     child: MaterialButton(
//       materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//       height: 56.h,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       onPressed: _isLoading ? null : _submitPayment,
//       child: _isLoading
//           ? SizedBox(
//               width: 24.w,
//               height: 24.w,
//               child: const CircularProgressIndicator(
//                 strokeWidth: 3,
//                 color: Colors.white,
//               ),
//             )
//           : Text(
//               'Confirm Payment',
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w400,
//                 color: Colors.white,
//                 letterSpacing: 0.5,
//               ),
//             ),
//     ),
//   );
// }
// }


import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/services/payment_services.dart';

class PaymentScreen extends StatefulWidget {
  final String bookingId;
  final String userId;
  final String serviceId;
  final double itemPrice;
  final double labourFee;

  const PaymentScreen({
    super.key,
    required this.bookingId,
    required this.userId,
    required this.serviceId,
    required this.itemPrice,
    required this.labourFee,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;

  double get totalAmount => widget.itemPrice + widget.labourFee;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submitPayment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final phone = _phoneController.text.trim();

    try {
      await PaymentService().makePayment(
        bookingId: widget.bookingId,
        phone: phone,
        method: 'evc', // Hardcoded to EVC since we removed the dropdown
      );

      if (!mounted) return;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        title: 'Success',
        desc: 'Payment completed successfully.',
        btnOkOnPress: () => Navigator.pop(context, true),
      ).show();
    } catch (e) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.scale,
        title: 'Payment Failed',
        desc: e.toString().replaceAll('Exception:', '').trim(),
        btnOkText: 'Try Again',
        btnOkOnPress: () {},
      ).show();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Complete Payment',
          style: TextStyle(
            fontWeight: FontWeight.w300,
            fontSize: 14,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),
                _buildPhoneInput(),
                SizedBox(height: 40.h),
                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: Text(
            'Mobile Number',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
              color: Colors.grey.shade700,
              letterSpacing: 0.5,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {});
          },
          child: TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            decoration: InputDecoration(
              hintText: '25261xxxxxxx',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14.sp,
              ),
              prefixIcon: Container(
                padding: EdgeInsets.all(14.w),
                child: Icon(
                  Iconsax.mobile,
                  size: 20.w,
                  color: Colors.grey.shade700,
                ),
              ),
              filled: true,
              fillColor: Colors.grey.shade50,
              contentPadding: EdgeInsets.symmetric(
                vertical: 16.h,
                horizontal: 16.w,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: Colors.grey.shade200,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: const Color(0xFF1976D2),
                  width: 1.5,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: Colors.red.shade400,
                  width: 1.5,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: Colors.red.shade400,
                  width: 1.5,
                ),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.never,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your mobile number';
              }
              if (!RegExp(r'^25261\d{7}$').hasMatch(value)) {
                return 'Invalid format. Must be 25261 followed by 7 digits';
              }
              return null;
            },
          ),
        ),
        AnimatedOpacity(
          opacity: _phoneController.text.isEmpty ? 0.6 : 1.0,
          duration: const Duration(milliseconds: 300),
          child: Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Text(
              'Somalia (+252)',
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: MaterialButton(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        height: 56.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        onPressed: _isLoading ? null : _submitPayment,
        child: _isLoading
            ? SizedBox(
                width: 24.w,
                height: 24.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 3,
                  color: Colors.white,
                ),
              )
            : Text(
                'Confirm Payment',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
      ),
    );
  }
}