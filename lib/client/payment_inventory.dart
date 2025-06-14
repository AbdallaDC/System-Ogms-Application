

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
        title: const Text("Confirm Payment"),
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
            _buildSummaryTile("Item", widget.itemName),
            _buildSummaryTile("Quantity", widget.quantity.toString()),
            _buildSummaryTile("Inventory ID", widget.inventoryId),
            _buildSummaryTile("Total Amount", "\$${widget.totalAmount.toStringAsFixed(2)}"),

            SizedBox(height: 20.h),
            Text("Phone Number", style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500)),
            SizedBox(height: 6.h),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "Enter payment number",
                prefixIcon: Icon(Iconsax.call, size: 20.sp),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
              ),
            ),

            SizedBox(height: 16.h),
            Text("Payment Method", style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500)),
            SizedBox(height: 6.h),
            DropdownButtonFormField<String>(
              value: _selectedMethod,
              items: _methods.map((method) {
                return DropdownMenuItem(
                  value: method,
                  child: Text(method.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedMethod = value!),
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
              ),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitPayment,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: _isSubmitting
                    ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                    : Text("Confirm Payment", style: TextStyle(fontSize: 14.sp, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryTile(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600)),
          Text(value, style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
