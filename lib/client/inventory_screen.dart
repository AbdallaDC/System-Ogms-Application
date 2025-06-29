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
// Widget _buildInventoryCard(Map<String, dynamic> item) {
//   return GestureDetector(
//     onTap: () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => InventoryDetailScreen(item: item)),
//       );
//     },
//     child: Container(
//       margin: EdgeInsets.only(bottom: 16.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.all(16.w),
//             child: Row(
//               children: [
//                 Container(
//                   width: 48.w,
//                   height: 48.h,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF1976D2).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                   child: Icon(
//                     Iconsax.box,
//                     color: const Color(0xFF1976D2),
//                     size: 24.w,
//                   ),
//                 ),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item['name'],
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       SizedBox(height: 4.h),
//                       Text(
//                         '\$${item['price'].toStringAsFixed(2)}',
//                         style: TextStyle(
//                           fontSize: 14.sp,
//                           color: const Color(0xFF1976D2),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Divider(height: 1.h, color: Colors.grey.shade100),
//           Padding(
//             padding: EdgeInsets.all(16.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(
//                       Iconsax.document_text,
//                       size: 16.w,
//                       color: Colors.grey.shade600,
//                     ),
//                     SizedBox(width: 8.w),
//                     Text(
//                       'Description',
//                       style: TextStyle(
//                         fontSize: 13.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8.h),
//                 Text(
//                   item['description'],
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: Colors.grey.shade800,
//                     height: 1.4,
//                   ),
//                 ),
//                 SizedBox(height: 16.h),
//                 Row(
//                   children: [
                    
//                     _buildInventoryDetailItem(
//                       icon: Iconsax.tag,
//                       label: 'Type',
//                       value: item['type'],
//                     ),
//                     SizedBox(width: 16.w),
                  
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _buildInventoryDetailItem({
//   required IconData icon,
//   required String label,
//   required String value,
// }) {
//   return Expanded(
//     child: Row(
//       children: [
//         Icon(icon, size: 16.w, color: Colors.grey.shade600),
//         SizedBox(width: 8.w),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//             SizedBox(height: 2.h),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
// }


Widget _buildInventoryCard(Map<String, dynamic> item) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => InventoryDetailScreen(item: item)),
      );
    },
    child: Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1976D2).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Icon(
                      Iconsax.box,
                      size: 24.w,
                      color: const Color(0xFF1976D2),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name'],
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                          letterSpacing: 0.1
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '\$${item['price'].toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF1976D2),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1.h, color: Colors.grey.shade100),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Description Section
                Row(
                  children: [
                    Icon(
                      Iconsax.document_text,
                      size: 16.w,
                      color: Colors.grey.shade600,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  item['description'],
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade800,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 16.h),
                
                // Type Section with Full Width
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Iconsax.tag,
                        size: 18.w,
                        color: const Color(0xFF1976D2),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Item type',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              item['type'],
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}