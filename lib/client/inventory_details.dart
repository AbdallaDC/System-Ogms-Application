import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:online_garage_management_system/client/payment_inventory.dart';

class InventoryDetailScreen extends StatefulWidget {
  final Map<String, dynamic> item;
  const InventoryDetailScreen({super.key, required this.item});

  @override
  State<InventoryDetailScreen> createState() => _InventoryDetailScreenState();
}

class _InventoryDetailScreenState extends State<InventoryDetailScreen> {
  int _selectedQty = 1;

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF1976D2);
    final Color textColor = Colors.grey.shade800;
    final Color labelColor = Colors.grey.shade500;
    final double price = (widget.item['price'] as num).toDouble();
    final int availableQty = widget.item['quantity'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.item['name'],
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
        ),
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
      // Product Card
      Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.item['name'],
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              widget.item['description'],
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
                height: 1.4,
              ),
            ),
            SizedBox(height: 20.h),
            
            // Info Rows
            _buildInfoRow("Type", widget.item['type'], Colors.grey.shade600),
            SizedBox(height: 12.h),
            _buildInfoRow("Available", "$availableQty pcs", Colors.grey.shade600),
            SizedBox(height: 12.h),
            _buildInfoRow(
              "Unit Price",
              "\$${price.toStringAsFixed(2)}",
              Colors.grey.shade600,
            ),
            SizedBox(height: 20.h),
            
            // Quantity Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Quantity",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _selectedQty > 1
                            ? () => setState(() => _selectedQty--)
                            : null,
                        icon: Icon(Icons.remove, size: 20.w),
                        color: _selectedQty > 1 
                            ? const Color(0xFF1976D2) 
                            : Colors.grey.shade400,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Text(
                          "$_selectedQty",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: _selectedQty < availableQty
                            ? () => setState(() => _selectedQty++)
                            : null,
                        icon: Icon(Icons.add, size: 20.w),
                        color: _selectedQty < availableQty
                            ? const Color(0xFF1976D2)
                            : Colors.grey.shade400,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            
            // Total Price
            Divider(height: 1.h, color: Colors.grey.shade100),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.grey.shade700,
                  ),
                ),
                Text(
                  "\$${(price * _selectedQty).toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1976D2),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      SizedBox(height: 24.h),
      
      // Action Buttons
     Row(
  children: [
    Expanded(
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: ElevatedButton(
          onPressed: () {
            final itemName = widget.item['name'];
            final quantity = _selectedQty;
            final totalAmount = price * quantity;
            
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentInventoryScreen(
                  itemName: itemName,
                  totalAmount: totalAmount,
                  inventoryId: widget.item['_id'],
                  quantity: quantity,
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 0,
          ),
          child: Text(
            "Buy Now",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    ),
    SizedBox(width: 12.w),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pop(context),
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          "Cancel",
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  ],
),
    ],
  ),
),
    
    );
  }



Widget _buildInfoRow(String label, String value, Color labelColor) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 4.h),  // Added vertical spacing
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,  // Better alignment
      children: [
        Text(
          "$label", 
          style: TextStyle(
            fontSize: 13.sp,
            color: labelColor.withOpacity(0.8),  // Softer color
            fontWeight: FontWeight.w400,        // Lighter weight
            letterSpacing: 0.2,                 // Slight letter spacing
            height: 1.4,                        // Better line height
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black87,              // Darker for better contrast
            letterSpacing: 0.1,                 // Subtle letter spacing
            height: 1.4,
          ),
        ),
      ],
    ),
  );
}
}