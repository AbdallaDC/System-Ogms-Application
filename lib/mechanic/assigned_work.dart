

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/assign_model.dart';
import 'package:online_garage_management_system/services/assign_services.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AssignedWorkScreen extends StatefulWidget {
  const AssignedWorkScreen({super.key});

  @override
  State<AssignedWorkScreen> createState() => _AssignedWorkScreenState();
}

class _AssignedWorkScreenState extends State<AssignedWorkScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchTerm = '';
  int _currentTab = 0;
  List<AssignModel> _allAssignments = [];
  bool _isLoading = true;
  bool _hasError = false;
  final AssignWorkService _assignService = AssignWorkService();
  final Color _primaryColor = const Color(0xFF1976D2);
  final Color _secondaryColor = const Color(0xFF2196F3);

  @override
  void initState() {
    super.initState();
    _fetchAssignments();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchAssignments() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    
    try {
      final assignments = await _assignService.fetchMyAssignedWorks();
      setState(() {
        _allAssignments = assignments;
      });
    } catch (e) {
      setState(() => _hasError = true);
      debugPrint("Assignment fetch error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateAssignmentStatus(String assignId, String newStatus) async {
    try {
      final updated = await _assignService.updateAssignWorkStatus(assignId, newStatus);
      if (updated) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("Status updated successfully"),
            backgroundColor: _primaryColor,
          ),
        );
        // Refresh the assignments list
        await _fetchAssignments();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  List<AssignModel> get _filteredAssignments {
    List<AssignModel> assignments;

    switch (_currentTab) {
      case 1:
        assignments = _allAssignments.where((a) => a.status == 'pending').toList();
        break;
      case 2:
        assignments = _allAssignments.where((a) => a.status == 'completed').toList();
        break;
      default:
        assignments = _allAssignments;
    }

    if (_searchTerm.isNotEmpty) {
      assignments = assignments.where((a) {
        final serviceName = a.booking?.service?.serviceName ?? '';
        final assignId = a.assignId;
        final bookingDate = a.booking?.bookingDate ?? '';
        return serviceName.toLowerCase().contains(_searchTerm.toLowerCase()) ||
            assignId.toLowerCase().contains(_searchTerm.toLowerCase()) ||
            bookingDate.toLowerCase().contains(_searchTerm.toLowerCase());
      }).toList();
    }

    return assignments;
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFFFA726); // Orange
      case 'completed':
        return const Color(0xFF4CAF50); // Green
      case 'cancelled':
        return const Color(0xFFEF5350); // Red
      default:
        return Colors.grey;
    }
  }


void _showTransferHistoryDialog(AssignModel assignment) {
  final Color _primaryColor = const Color(0xFF1976D2);
  final Color _secondaryColor = const Color(0xFF2196F3);

  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with gradient
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_primaryColor, _secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.history_rounded, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      "Transfer History",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Content (unchanged logic)
              Padding(
                padding: const EdgeInsets.all(16),
                child: assignment.transferHistory.isEmpty
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.history_toggle_off,
                            size: 48,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "No transfer records found",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    : SizedBox(
                        height: 200, // Fixed height with scroll
                        child: ListView(
                          shrinkWrap: true,
                          children: assignment.transferHistory.map((transfer) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _secondaryColor.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: _secondaryColor.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.swap_horiz_rounded,
                                    color: _primaryColor,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      "From ${transfer.fromName} to ${transfer.toName}",
                                      style: TextStyle(
                                        color: Colors.grey[800],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
              ),

              // Close button (unchanged logic)
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: _primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text("Close"),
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
    void _showStatusBottomSheet(AssignModel assignment) {
    final statusOptions = ['pending', 'completed', 'cancelled'];
    String selectedStatus = assignment.status;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Update Status',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  ...statusOptions.map((status) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: ListTile(
                        onTap: () {
                          setState(() => selectedStatus = status);
                        },
                        leading: Container(
                          width: 24.w,
                          height: 24.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selectedStatus == status
                                ? _getStatusColor(status)
                                : Colors.transparent,
                            border: Border.all(
                              color: selectedStatus == status
                                  ? _getStatusColor(status)
                                  : Colors.grey.shade300,
                              width: 1.5.w,
                            ),
                          ),
                          child: selectedStatus == status
                              ? Icon(
                                  Icons.check,
                                  size: 16.w,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        title: Text(
                          status.replaceAll('_', ' ').toUpperCase(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        minLeadingWidth: 0,
                        contentPadding: EdgeInsets.zero,
                      ),
                    );
                  }).toList(),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        await _updateAssignmentStatus(assignment.id, selectedStatus);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'CONFIRM UPDATE',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLoadingSkeleton() {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: 4,
        itemBuilder: (_, __) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Container(
            height: 180.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: 64.w,
            color: Colors.grey.shade400,
          ),
          SizedBox(height: 16.h),
          Text(
            'No assignments found',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'You currently have no assigned works',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: _fetchAssignments,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              padding: EdgeInsets.symmetric(
                horizontal: 32.w,
                vertical: 14.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Refresh',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 64.w,
            color: Colors.red.shade400,
          ),
          SizedBox(height: 16.h),
          Text(
            'Failed to load assignments',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Please check your connection and try again',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: _fetchAssignments,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              padding: EdgeInsets.symmetric(
                horizontal: 32.w,
                vertical: 14.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Retry',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentCard(AssignModel assignment) {
    final statusColor = _getStatusColor(assignment.status);
    final booking = assignment.booking;
    final user = assignment.user;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade200, width: 1),
                  ),
                  child: Icon(
                    Iconsax.calendar_1,
                    size: 18.w,
                    color: _primaryColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking?.bookingDate ?? 'No date',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Assign ID: ${assignment.assignId}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Iconsax.setting_2,
                      size: 16.w,
                      color: Colors.grey.shade600,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Service: ',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        booking?.service?.serviceName ?? 'N/A',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                // Row(
                //   children: [
                //     Icon(
                //       Iconsax.user,
                //       size: 16.w,
                //       color: Colors.grey.shade600,
                //     ),
                //     SizedBox(width: 8.w),
                //     Text(
                //       'Customer: ',
                //       style: TextStyle(
                //         fontSize: 13.sp,
                //         color: Colors.grey.shade600,
                //       ),
                //     ),
                //     Expanded(
                //       child: Text(
                //         user?.name ?? 'N/A',
                //         style: TextStyle(
                //           fontSize: 14.sp,
                //           fontWeight: FontWeight.w400,
                //           color: Colors.black87,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                if (assignment.usedInventory.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Iconsax.box,
                            size: 16.w,
                            color: Colors.grey.shade600,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Inventory: ',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      ...assignment.usedInventory.map((item) => Padding(
                            padding: EdgeInsets.only(left: 24.w, bottom: 4.h),
                            child: Text(
                              '${item.itemName} (Qty: ${item.quantity})',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          )),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                  onPressed: () {
  _showTransferHistoryDialog(assignment);
},

                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      side: BorderSide(
                        color: Colors.grey.shade300,
                        width: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      'View Details',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade800,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _showStatusBottomSheet(assignment),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: statusColor.withOpacity(0.3),
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          assignment.status.replaceAll('_', ' ').toUpperCase(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: statusColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _currentTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTab = index),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 2.w),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
                    colors: [_primaryColor, _secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            borderRadius: BorderRadius.circular(6.r),
            border: isSelected
                ? null
                : Border.all(color: Colors.grey.shade300, width: 0.5),
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.w300 : FontWeight.w300,
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1.w, height: 20.h, color: Colors.grey.shade200);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),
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
                  _buildTabItem('Completed', 2),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _fetchAssignments,
                child: _isLoading && _filteredAssignments.isEmpty
                    ? _buildLoadingSkeleton()
                    : _hasError
                        ? _buildErrorState()
                        : _filteredAssignments.isEmpty
                            ? _buildEmptyState()
                            : ListView.separated(
                                itemCount: _filteredAssignments.length,
                                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                                itemBuilder: (_, index) =>
                                    _buildAssignmentCard(_filteredAssignments[index]),
                              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}