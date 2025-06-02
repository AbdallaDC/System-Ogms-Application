


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class AssignedWorkScreen extends StatefulWidget {
  const AssignedWorkScreen({super.key});

  @override
  State<AssignedWorkScreen> createState() => _AssignedWorkScreenState();
}

class _AssignedWorkScreenState extends State<AssignedWorkScreen> {
  int _currentTab = 0;
  final List<Map<String, dynamic>> _assignments = [
    {
      'id': 'WRK-001',
      'service': 'Oil Change',
      'vehicle': 'Toyota Camry (ABC-123)',
      'customer': 'Abdiaziiz',
      'date': '2023-06-15',
      'time': '10:30 AM',
      'status': 'Pending',
      'priority': 'Medium',
    },
    {
      'id': 'WRK-002',
      'service': 'Brake Inspection',
      'vehicle': 'Honda Civic (XYZ-789)',
      'customer': 'Abukar',
      'date': '2023-06-16',
      'time': '2:00 PM',
      'status': 'In Progress',
      'priority': 'High',
    },
    {
      'id': 'WRK-003',
      'service': 'Tire Rotation',
      'vehicle': 'Nissan Altima (DEF-456)',
      'customer': 'Mohamed',
      'date': '2023-06-17',
      'time': '9:00 AM',
      'status': 'Completed',
      'priority': 'Low',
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
          'Assigned Work',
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
                  _buildTabItem('Pending', 1),
                  _buildDivider(),
                  _buildTabItem('In Progress', 2),
                  _buildDivider(),
                  _buildTabItem('Completed', 3),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Stats Cards
            Row(
              children: [
                _buildStatCard('Total', _assignments.length.toString(), const Color(0xFF4361EE)),
                SizedBox(width: 12.w),
                _buildStatCard('Pending', 
                  _assignments.where((a) => a['status'] == 'Pending').length.toString(), 
                  const Color(0xFFFFA726)),
                SizedBox(width: 12.w),
                _buildStatCard('In Progress', 
                  _assignments.where((a) => a['status'] == 'In Progress').length.toString(), 
                  const Color(0xFF42A5F5)),
              ],
            ),
            SizedBox(height: 24.h),

            // Assignment List
            Expanded(
              child: ListView.separated(
                itemCount: _assignments.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, index) => _buildAssignmentCard(_assignments[index]),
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

  Widget _buildAssignmentCard(Map<String, dynamic> assignment) {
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
                  color: _getStatusColor(assignment['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    Iconsax.car,
                    size: 20.sp,
                    color: _getStatusColor(assignment['status']),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      assignment['service'],
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      assignment['customer'],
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
                    assignment['date'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: _getStatusColor(assignment['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      assignment['status'],
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: _getStatusColor(assignment['status']),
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
                  Icon(Iconsax.clock, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    assignment['time'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Iconsax.car, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    assignment['vehicle'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(_getPriorityIcon(assignment['priority']), 
                    size: 14.sp, 
                    color: _getPriorityColor(assignment['priority'])),
                  SizedBox(width: 4.w),
                  Text(
                    assignment['priority'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: _getPriorityColor(assignment['priority']),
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
      case 'Pending':
        return const Color(0xFFFFA726);
      case 'In Progress':
        return const Color(0xFF42A5F5);
      case 'Completed':
        return const Color(0xFF66BB6A);
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return const Color(0xFFEF5350);
      case 'medium':
        return const Color(0xFFFFA726);
      case 'low':
        return const Color(0xFF66BB6A);
      default:
        return Colors.grey;
    }
  }

  IconData _getPriorityIcon(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Iconsax.warning_2;
      case 'medium':
        return Iconsax.info_circle;
      case 'low':
        return Iconsax.arrow_circle_down;
      default:
        return Iconsax.info_circle;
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
}

