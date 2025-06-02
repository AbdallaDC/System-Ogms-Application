import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  int _currentTab = 0;
  final List<Map<String, dynamic>> _vehicles = [
    {
      'owner': '682c58b474cf442e59967a18',
      'make': 'Toyota',
      'model': 'Corolla',
      'year': 2024,
      'status': 'Active',
    },
    {
      'owner': '682c58b474cf442e59967a18',
      'make': 'Honda',
      'model': 'Civic',
      'year': 2023,
      'status': 'Active',
    },
    {
      'owner': '682c58b474cf442e59967a18',
      'make': 'Ford',
      'model': 'F-150',
      'year': 2022,
      'status': 'Inactive',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'Vehicle Management',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade800,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Iconsax.search_normal, size: 22.sp, color: Colors.grey.shade600),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewVehicleModal(context),
        backgroundColor: const Color(0xFF4361EE),
        child: const Icon(Iconsax.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            // Filter Tabs
            Container(
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  _buildTabItem('All', 0),
                  _buildDivider(),
                  _buildTabItem('Active', 1),
                  _buildDivider(),
                  _buildTabItem('Inactive', 2),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Stats Cards
            Row(
              children: [
                _buildStatCard('Total', _vehicles.length.toString(), const Color(0xFF4361EE)),
                SizedBox(width: 12.w),
                _buildStatCard(
                  'Active', 
                  _vehicles.where((v) => v['status'] == 'Active').length.toString(), 
                  const Color(0xFF3A0CA3),
                ),
                SizedBox(width: 12.w),
                _buildStatCard('Makes', '3', const Color(0xFF4CC9F0)),
              ],
            ),
            SizedBox(height: 24.h),

            // Vehicle List
            Expanded(
              child: ListView.separated(
                itemCount: _vehicles.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, index) => _buildVehicleCard(_vehicles[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        height: 100.h,
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleCard(Map<String, dynamic> vehicle) {
    return Container(
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: _getStatusColor(vehicle['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    Iconsax.car,
                    size: 20.sp,
                    color: _getStatusColor(vehicle['status']),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${vehicle['make']} ${vehicle['model']}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Year: ${vehicle['year']}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    vehicle['owner'].substring(0, 6) + '...',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: _getStatusColor(vehicle['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      vehicle['status'],
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: _getStatusColor(vehicle['status']),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Iconsax.car, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    vehicle['make'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Iconsax.calendar, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    vehicle['year'].toString(),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return const Color(0xFF66BB6A);
      case 'Inactive':
        return const Color(0xFFEF5350);
      default:
        return Colors.grey;
    }
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _currentTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4361EE).withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1.w,
      height: 20.h,
      color: Colors.grey.shade200,
    );
  }

  void _showNewVehicleModal(BuildContext context) {
    final TextEditingController makeController = TextEditingController();
    final TextEditingController modelController = TextEditingController();
    final TextEditingController yearController = TextEditingController();
    String status = 'Active';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.w,
          right: 16.w,
          top: 24.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'New Vehicle',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 24.h),
            TextFormField(
              controller: makeController,
              decoration: InputDecoration(
                labelText: 'Make',
                prefixIcon: Icon(Iconsax.car, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: modelController,
              decoration: InputDecoration(
                labelText: 'Model',
                prefixIcon: Icon(Iconsax.car, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: yearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Year',
                prefixIcon: Icon(Iconsax.calendar, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Status',
                prefixIcon: Icon(Iconsax.activity, size: 18.sp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              value: status,
              items: ['Active', 'Inactive'].map((String value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                status = value.toString();
              },
            ),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4361EE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  if (makeController.text.isNotEmpty && 
                      modelController.text.isNotEmpty && 
                      yearController.text.isNotEmpty) {
                    setState(() {
                      _vehicles.add({
                        'owner': '682c58b474cf442e59967a18', // Default owner ID
                        'make': makeController.text,
                        'model': modelController.text,
                        'year': int.tryParse(yearController.text) ?? 2023,
                        'status': status,
                      });
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  'Add Vehicle',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}