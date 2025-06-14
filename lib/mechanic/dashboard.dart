import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardAssigned extends StatelessWidget {
  const DashboardAssigned({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> stats = [
      {'label': 'Total Jobs', 'count': 20, 'color': const Color(0xFF4361EE)},
      {'label': 'Pending', 'count': 5, 'color': const Color(0xFF3A0CA3)},
      {'label': 'Completed', 'count': 15, 'color': const Color(0xFF4CC9F0)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assigned Overview'),
        backgroundColor: const Color(0xFF3A0CA3),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: stats.map((item) {
            return Container(
              margin: EdgeInsets.only(bottom: 16.h),
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    item['color'].withOpacity(0.9),
                    item['color'].withOpacity(0.6),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: item['color'].withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item['label'],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    item['count'].toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
