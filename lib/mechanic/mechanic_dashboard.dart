


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/assign_model.dart';
import 'package:online_garage_management_system/services/assign_services.dart';

class MechanicDashboardScreen extends StatefulWidget {
  const MechanicDashboardScreen({super.key});

  @override
  State<MechanicDashboardScreen> createState() => _MechanicDashboardScreenState();
}

class _MechanicDashboardScreenState extends State<MechanicDashboardScreen> {
  final AssignWorkService _assignService = AssignWorkService();
  late Future<List<AssignModel>> _assignmentsFuture;
  int _assignedCount = 0;
  int _completedCount = 0;
  int _inProgressCount = 0;
  int _pendingCount = 0;
  final Color _primaryColor = const Color(0xFF1976D2);
  final Color _secondaryColor = const Color(0xFF2196F3);

  @override
  void initState() {
    super.initState();
    _fetchAssignments();
  }

  Future<void> _fetchAssignments() async {
    setState(() {
      _assignmentsFuture = _assignService.fetchMyAssignedWorks().then((assignments) {
        // Calculate counts for each status
        _assignedCount = assignments.length;
        _completedCount = assignments.where((a) => a.status == 'completed').length;
        _inProgressCount = assignments.where((a) => a.status == 'in_progress').length;
        _pendingCount = assignments.where((a) => a.status == 'pending').length;
        
        // Return only recent jobs (last 5)
        return assignments.take(5).toList();
      });
    });
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'in_progress':
        return const Color(0xFFFFA726);
      case 'pending':
        return const Color(0xFFF44336);
      default:
        return Colors.grey;
    }
  }

  String _formatStatus(String status) {
    return status.replaceAll('_', ' ').toUpperCase();
  }

  void _showJobDetails(BuildContext context, AssignModel job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    margin: EdgeInsets.only(bottom: 16.h),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                Text(
                  'Job Details',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 20.h),
                
                // Job Information
                Text(
                  job.booking?.service?.serviceName ?? 'Service',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 8.h),
                
                Row(
                  children: [
                    Icon(Iconsax.car, size: 16.sp, color: Colors.grey.shade600),
                    SizedBox(width: 8.w),
                   
                  ],
                ),
                SizedBox(height: 8.h),
                
                Row(
                  children: [
                    Icon(Iconsax.calendar, size: 16.sp, color: Colors.grey.shade600),
                    SizedBox(width: 8.w),
                    Text(
                      job.booking?.bookingDate ?? 'Date not specified',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
       
                
  
                SizedBox(height: 20.h),
                
                // Status
                Row(
                  children: [
                    Container(
                      width: 12.w,
                      height: 12.w,
                      decoration: BoxDecoration(
                        color: _getStatusColor(job.status),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _formatStatus(job.status),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                
                // Close Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                    ),
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    Color? gradientStart,
    Color? gradientEnd,
  }) {
    return Expanded(
      child: Container(
        height: 145.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                gradient: LinearGradient(
                  colors: [
                    gradientStart ?? _primaryColor,
                    gradientEnd ?? _secondaryColor,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(icon, color: Colors.white, size: 20.sp),
            ),
            SizedBox(height: 12.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade800,
              ),
            ),
            SizedBox(height: 0.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobItem(BuildContext context, AssignModel job) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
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
                  color: _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Iconsax.car,
                  color: _primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.booking?.service?.serviceName ?? 'Service',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 2.h),
                   
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: _getStatusColor(job.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(
                    color: _getStatusColor(job.status).withOpacity(0.3),
                  ),
                ),
                child: Text(
                  _formatStatus(job.status),
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: _getStatusColor(job.status),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade100, height: 1.h),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                job.booking?.bookingDate ?? 'Date',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              TextButton(
                onPressed: () => _showJobDetails(context, job),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size(50.w, 30.h),
                ),
                child: Text(
                  'View Details',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: _primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
     
      body: FutureBuilder<List<AssignModel>>(
        future: _assignmentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _fetchAssignments,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                // Stats Row 1
                Row(
                  children: [
                    _buildStatCard(
                      icon: Iconsax.clipboard_text,
                      title: "Assigned Jobs",
                      value: _assignedCount.toString(),
                    ),
                     SizedBox(width: 5.w),
                    _buildStatCard(
                      icon: Iconsax.warning_2,
                      title: "Pending",
                      value: _pendingCount.toString(),
                      gradientStart: const Color(0xFFF44336),
                      gradientEnd: const Color(0xFFFF5252),
                    ),
                    SizedBox(width: 5.w),
                    _buildStatCard(
                      icon: Iconsax.tick_circle,
                      title: "Completed",
                      value: _completedCount.toString(),
                      gradientStart: const Color(0xFF4CAF50),
                      gradientEnd: const Color(0xFF8BC34A),
                    ),
                    
                  ],
                ),
                SizedBox(height: 12.h),
                
                // Stats Row 2
                Row(
                  children: [
            
                  
                    
                  ],
                ),
                SizedBox(height: 24.h),

                // Recent Jobs Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Text(
                    'Recent Jobs',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                // Recent Jobs List
                Expanded(
                  child: snapshot.hasData && snapshot.data!.isNotEmpty
                      ? ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) => 
                              _buildJobItem(context, snapshot.data![index]),
                        )
                      : Center(
                          child: Text(
                            'No recent jobs found',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}