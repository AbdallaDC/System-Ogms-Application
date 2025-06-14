
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/client/inventory_details.dart';
import 'package:online_garage_management_system/services/inventory_services.dart';


class ClientInventoryScreen extends StatefulWidget {
  const ClientInventoryScreen({super.key});

  @override
  State<ClientInventoryScreen> createState() => _ClientInventoryScreenState();
}

class _ClientInventoryScreenState extends State<ClientInventoryScreen> {
  List<Map<String, dynamic>> _inventoryList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInventory();
  }

  Future<void> _loadInventory() async {
    setState(() => _isLoading = true);
    try {
      _inventoryList = await InventoryServices().fetchInventoryItems();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "My Inventory",
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w300),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child:
            _inventoryList.isEmpty
                ? Center(child: Text("No items in inventory"))
                : ListView.separated(
                  itemCount: _inventoryList.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12.h),
                  itemBuilder:
                      (_, index) => _buildInventoryCard(_inventoryList[index]),
                ),
      ),
    );
  }

  Widget _buildInventoryCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => InventoryDetailScreen(item: item)),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1976D2).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Iconsax.box,
                    color: const Color(0xFF1976D2),
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    item['name'],
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
                Text(
                  "\$${item['price'].toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(
                  Iconsax.textalign_justifycenter,
                  size: 14.sp,
                  color: Colors.grey.shade500,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    item['description'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade500),
                SizedBox(width: 4.w),
                Text(
                  'Type: ${item['type']}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(
                  Iconsax.box_tick,
                  size: 14.sp,
                  color: Colors.grey.shade500,
                ),
                SizedBox(width: 4.w),
                Text(
                  'Qty: ${item['quantity']}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
