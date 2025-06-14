
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:garage/model/assign_model.dart';
// import 'package:garage/services/assign_services.dart';
// import 'package:iconsax/iconsax.dart';



// class AssignedWork extends StatefulWidget {
//   const AssignedWork({super.key});

//   @override
//   State<AssignedWork> createState() => _AssignedWorkState();
// }

// class _AssignedWorkState extends State<AssignedWork> {
//   List<AssignModel> _assignments = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchAssignments();
//   }

//   Future<void> _fetchAssignments() async {
//     try {
//       final data = await AssignService().fetchMyAssignments();
//       setState(() {
//         _assignments = data;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() => _isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: ${e.toString()}')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           'Assigned Work',
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w300,
//             letterSpacing: 0.5,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: _isLoading
//             ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
//             : _assignments.isEmpty
//                 ? Center(child: Text('No assigned work found.'))
//                 : ListView.separated(
//                     itemCount: _assignments.length,
//                     separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                     itemBuilder: (_, index) =>
//                         _buildAssignCard(_assignments[index]),
//                   ),
//       ),
//     );
//   }

//   Widget _buildAssignCard(AssignModel assign) {
//     return Container(
//       padding: EdgeInsets.all(16.r),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40.w,
//                 height: 40.h,
//                 decoration: BoxDecoration(
//                   color: Colors.green.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: Center(
//                   child: Icon(
//                     Iconsax.task_square,
//                     color: Colors.green,
//                     size: 20.sp,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Booking: ${assign.bookingId ?? 'N/A'}',
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.grey.shade800,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       'Status: ${assign.status}',
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding:
//                     EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                 decoration: BoxDecoration(
//                   color: _getStatusColor(assign.status).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(6.r),
//                 ),
//                 child: Text(
//                   assign.status.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 11.sp,
//                     color: _getStatusColor(assign.status),
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
        

//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'completed':
//         return const Color(0xFF66BB6A);
//       case 'pending':
//         return const Color(0xFFFFA726);
//       case 'cancelled':
//         return const Color(0xFFEF5350);
//       default:
//         return Colors.grey;
//     }
//   }
// }
