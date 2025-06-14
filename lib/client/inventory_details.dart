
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
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item['name'],
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    widget.item['description'],
                    style: TextStyle(fontSize: 13.sp, color: labelColor),
                  ),
                  SizedBox(height: 16.h),
                  _buildInfoRow("Type", widget.item['type'], labelColor),
                  SizedBox(height: 8.h),
                  _buildInfoRow("Available", "$availableQty pcs", labelColor),
                  SizedBox(height: 8.h),
                  _buildInfoRow(
                    "Unit Price",
                    "\$${price.toStringAsFixed(2)}",
                    labelColor,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Quantity",
                        style: TextStyle(fontSize: 13.sp, color: labelColor),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed:
                                _selectedQty > 1
                                    ? () => setState(() => _selectedQty--)
                                    : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text(
                            "$_selectedQty",
                            style: TextStyle(fontSize: 14.sp),
                          ),
                          IconButton(
                            onPressed:
                                _selectedQty < availableQty
                                    ? () => setState(() => _selectedQty++)
                                    : null,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "Total: \$${(price * _selectedQty).toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final itemName = widget.item['name'];
                      final quantity = _selectedQty;
                      final double unitPrice =
                          (widget.item['price'] as num).toDouble();
                      final totalAmount = unitPrice * quantity;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => PaymentInventoryScreen(
                                itemName: itemName,
                                totalAmount: totalAmount,
                                inventoryId: widget.item['_id'],
                                quantity: quantity,
                              ),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      "Buy",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(fontSize: 14.sp, color: Colors.black87),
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
    return Row(
      children: [
        Text("$label: ", style: TextStyle(fontSize: 13.sp, color: labelColor)),
        Text(
          value,
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
