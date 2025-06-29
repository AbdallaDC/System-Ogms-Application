

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/services/payment_inventory_services.dart';


class PaymentInventoryScreen extends StatefulWidget {
  final String itemName;
  final double totalAmount;
  final String inventoryId;
  final int quantity;

  const PaymentInventoryScreen({
    super.key,
    required this.itemName,
    required this.totalAmount,
    required this.inventoryId,
    required this.quantity,
  });

  @override
  State<PaymentInventoryScreen> createState() => _PaymentInventoryScreenState();
}

class _PaymentInventoryScreenState extends State<PaymentInventoryScreen> {
  final TextEditingController _phoneController = TextEditingController();
  String _selectedMethod = "evc";
  bool _isSubmitting = false;

  final List<String> _methods = ['evc', 'telesom', 'golis'];
  Future<void> _submitPayment() async {
  if (_phoneController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please enter a phone number.")),
    );
    return;
  }

  setState(() => _isSubmitting = true);
  try {
    await InventoryPaymentService().payForInventory(
      inventoryId: widget.inventoryId,
      phone: _phoneController.text.trim(),
      method: _selectedMethod,
      quantity: widget.quantity,
    );

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Payment Successful"),
        content: Text(
          "You paid \$${widget.totalAmount.toStringAsFixed(2)} for ${widget.quantity} x ${widget.itemName} via $_selectedMethod.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            child: const Text("Done"),
          ),
        ],
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Payment failed: $e')),
    );
  } finally {
    setState(() => _isSubmitting = false);
  }
}


  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF1976D2);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
       title: const Text('Complete Payment', style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14, letterSpacing: 1),),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Summary Cards
      Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
         
        ),
        child: Column(
          children: [
            _buildSummaryTile("Item", widget.itemName),
            Divider(height: 24.h, color: Colors.grey.shade100),
            _buildSummaryTile("Quantity", widget.quantity.toString()),
            Divider(height: 24.h, color: Colors.grey.shade100),
            _buildSummaryTile("Inventory ID", widget.inventoryId),
            Divider(height: 24.h, color: Colors.grey.shade100),
            _buildSummaryTile(
              "Total Amount", 
              "\$${widget.totalAmount.toStringAsFixed(2)}",
              valueStyle: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1976D2),
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 24.h),

      // Phone Number Input
      Text(
        "Phone Number",
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: Colors.grey.shade600,
          letterSpacing: 0.5,
        ),
      ),
      SizedBox(height: 8.h),
      TextField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: "25261xxxxxxx",
          hintStyle: TextStyle(color: Colors.grey.shade400),
          prefixIcon: Container(
            padding: EdgeInsets.all(14.w),
            child: Icon(
              Iconsax.call,
              size: 20.sp,
              color: Colors.grey.shade700,
            ),
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: 16.h,
            horizontal: 16.w,
          ),
        ),
      ),
      SizedBox(height: 20.h),

      // Payment Method Dropdown
      Text(
        "Payment Method",
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
          color: Colors.grey.shade600,
          letterSpacing: 0.5,
        ),
      ),
      SizedBox(height: 8.h),
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: Colors.grey.shade50,
        ),
        child: DropdownButtonFormField<String>(
          value: _selectedMethod,
          isExpanded: true,
          icon: Icon(Iconsax.arrow_down_1, size: 18.w),
          items: _methods.map((method) {
            return DropdownMenuItem(
              value: method,
              child: Text(
                method.toUpperCase(),
                style: TextStyle(fontSize: 14.sp),
              ),
            );
          }).toList(),
          onChanged: (value) => setState(() => _selectedMethod = value!),
          decoration: InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
          ),
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.black87,
          ),
        ),
      ),
      const Spacer(),

      // Confirm Button
     SizedBox(
  width: 380.w,
  child: ElevatedButton(
    onPressed: _isSubmitting ? null : _submitPayment,
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: const Color(0xFF1976D2),
      padding: EdgeInsets.symmetric(vertical: 18.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        if (_isSubmitting)
          Positioned(
            left: 20.w,
            child: SizedBox(
              width: 20.w,
              height: 20.w,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Colors.white,
              ),
            ),
          ),
        Text(
          _isSubmitting ? "PROCESSING..." : "Confirm Payment",
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            letterSpacing: 1,
          ),
        ),
      ],
    ),
  ),
),
    ],
  ),
),


    );
  }

Widget _buildSummaryTile(String label, String value, {TextStyle? valueStyle}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          color: Colors.grey.shade600,
        ),
      ),
      Text(
        value,
        style: valueStyle ?? TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
}
