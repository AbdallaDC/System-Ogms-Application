// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';

// class CompletedJobsScreen extends StatelessWidget {
//   // Sample completed jobs data
//   final List<Map<String, dynamic>> _completedJobs = [
    
//   ];

//   void _showJobDetails(BuildContext context, Map<String, dynamic> job) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (BuildContext context) {
//         return Container(
//           padding: EdgeInsets.all(20.w),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Center(
//                   child: Container(
//                     width: 40.w,
//                     height: 4.h,
//                     margin: EdgeInsets.only(bottom: 16.h),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(2.r),
//                     ),
//                   ),
//                 ),
//                 Text(
//                   'Job Details',
//                   style: TextStyle(
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 20.h),
                
//                 // Job Information
//                 Text(
//                   job['title'],
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w400,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
                
//                 Row(
//                   children: [
//                     Icon(Iconsax.car, size: 16.sp, color: Colors.grey.shade600),
//                     SizedBox(width: 8.w),
//                     Text(
//                       job['vehicle'],
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8.h),
                
//                 Row(
//                   children: [
//                     Icon(Iconsax.calendar, size: 16.sp, color: Colors.grey.shade600),
//                     SizedBox(width: 8.w),
//                     Text(
//                       job['date'],
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 8.h),
                
//                 Row(
//                   children: [
//                     Icon(Iconsax.user, size: 16.sp, color: Colors.grey.shade600),
//                     SizedBox(width: 8.w),
//                     Text(
//                       'Customer: ${job['customer']}',
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20.h),
                
//                 // Service Details
//                 Text(
//                   'Service Performed',
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
//                 Text(
//                   job['serviceDetails'],
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//                 SizedBox(height: 20.h),
                
//                 // Parts Used
//                 Text(
//                   'Parts Used',
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: job['partsUsed'].map<Widget>((part) {
//                     return Padding(
//                       padding: EdgeInsets.only(bottom: 4.h),
//                       child: Row(
//                         children: [
//                           Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade600),
//                           SizedBox(width: 8.w),
//                           Text(
//                             part,
//                             style: TextStyle(
//                               fontSize: 14.sp,
//                               color: Colors.grey.shade600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   }).toList(),
//                 ),
//                 SizedBox(height: 30.h),
                
//                 // Close Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xFF1976D2),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10.r),
//                       ),
//                       padding: EdgeInsets.symmetric(vertical: 14.h),
//                     ),
//                     child: Text(
//                       'Close',
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.white,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
      
//       body: Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 20,),
//             // Stats Card
//             Container(
//               padding: EdgeInsets.all(16.w),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.r),
//                 border: Border.all(color: Colors.grey.shade200),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 40.w,
//                     height: 40.h,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10.r),
//                       gradient: LinearGradient(
//                         colors: [Color(0xFF4CAF50), Color(0xFF8BC34A)],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                     ),
//                     child: Icon(Iconsax.tick_circle, color: Colors.white, size: 20.sp),
//                   ),
//                   SizedBox(width: 12.w),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         '${_completedJobs.length}',
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.grey.shade800,
//                         ),
//                       ),
//                       Text(
//                         'Completed Jobs',
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 24.h),

//             // Completed Jobs List
//             Expanded(
//               child: ListView.builder(
//                 itemCount: _completedJobs.length,
//                 itemBuilder: (context, index) {
//                   final job = _completedJobs[index];
//                   return Container(
//                     margin: EdgeInsets.only(bottom: 12.h),
//                     padding: EdgeInsets.all(16.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12.r),
//                       border: Border.all(color: Colors.grey.shade200),
//                     ),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               width: 40.w,
//                               height: 40.h,
//                               decoration: BoxDecoration(
//                                 color: Color(0xFF1976D2).withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(10.r),
//                               ),
//                               child: Icon(
//                                 Iconsax.car,
//                                 color: Color(0xFF1976D2),
//                                 size: 20.sp,
//                               ),
//                             ),
//                             SizedBox(width: 12.w),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     job['title'],
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.grey.shade800,
//                                     ),
//                                   ),
//                                   SizedBox(height: 2.h),
//                                   Text(
//                                     job['vehicle'],
//                                     style: TextStyle(
//                                       fontSize: 12.sp,
//                                       color: Colors.grey.shade600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
//                               decoration: BoxDecoration(
//                                 color: job['statusColor'].withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(5.r),
//                                 border: Border.all(
//                                   color: job['statusColor'].withOpacity(0.3),
//                                 ),
//                               ),
//                               child: Text(
//                                 'Completed',
//                                 style: TextStyle(
//                                   fontSize: 10.sp,
//                                   color: job['statusColor'],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 12.h),
//                         Divider(color: Colors.grey.shade100, height: 1.h),
//                         SizedBox(height: 12.h),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               job['date'],
//                               style: TextStyle(
//                                 fontSize: 12.sp,
//                                 color: Colors.grey.shade600,
//                               ),
//                             ),
//                             TextButton(
//                               onPressed: () => _showJobDetails(context, job),
//                               style: TextButton.styleFrom(
//                                 padding: EdgeInsets.zero,
//                                 minimumSize: Size(50.w, 30.h),
//                               ),
//                               child: Text(
//                                 'View Details',
//                                 style: TextStyle(
//                                   fontSize: 12.sp,
//                                   color: Color(0xFF1976D2),
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/assign_model.dart';
import 'package:online_garage_management_system/services/assign_services.dart';

class CompletedJobsScreen extends StatefulWidget {
  const CompletedJobsScreen({super.key});

  @override
  State<CompletedJobsScreen> createState() => _CompletedJobsScreenState();
}

class _CompletedJobsScreenState extends State<CompletedJobsScreen> {
  final AssignWorkService _assignService = AssignWorkService();
  late Future<List<AssignModel>> _completedJobsFuture;
  final Color _primaryColor = const Color(0xFF1976D2);

  @override
  void initState() {
    super.initState();
    _fetchCompletedJobs();
  }

  Future<void> _fetchCompletedJobs() async {
    setState(() {
      _completedJobsFuture = _assignService.fetchMyAssignedWorks().then((assignments) {
        return assignments.where((a) => a.status == 'completed').toList();
      });
    });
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
                SizedBox(height: 8.h),
                
                // Row(
                //   children: [
                //     Icon(Iconsax.user, size: 16.sp, color: Colors.grey.shade600),
                //     SizedBox(width: 8.w),
                //     // Text(
                //     //   'Customer: ${job.user?.name ?? 'N/A'}',
                //     //   style: TextStyle(
                //     //     fontSize: 14.sp,
                //     //     color: Colors.grey.shade600,
                //     //   ),
                //     // ),
                //   ],
                // ),
                SizedBox(height: 20.h),
                
                // Service Details
                Text(
                  'Service Performed',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 8.h),
             
                
                
                // Parts Used
                Text(
                  'Parts Used',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 8.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: job.usedInventory.map<Widget>((item) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Row(
                        children: [
                          Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade600),
                          SizedBox(width: 8.w),
                          Text(
                            '${item.itemName} (Qty: ${item.quantity})',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 30.h),
                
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
    
      body: FutureBuilder<List<AssignModel>>(
        future: _completedJobsFuture,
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
                    onPressed: _fetchCompletedJobs,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment, size: 48, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No completed jobs found',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Completed jobs will appear here',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          final completedJobs = snapshot.data!;

          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stats Card
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          gradient: LinearGradient(
                            colors: [const Color(0xFF4CAF50), const Color(0xFF8BC34A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(Iconsax.tick_circle, color: Colors.white, size: 20.sp),
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${completedJobs.length}',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.grey.shade800,
                            ),
                          ),
                          Text(
                            'Completed Jobs',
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
                SizedBox(height: 24.h),

                // Completed Jobs List
                Expanded(
                  child: ListView.builder(
                    itemCount: completedJobs.length,
                    itemBuilder: (context, index) {
                      final job = completedJobs[index];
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
                                          fontWeight: FontWeight.w600,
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
                                    color: const Color(0xFF4CAF50).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(5.r),
                                    border: Border.all(
                                      color: const Color(0xFF4CAF50).withOpacity(0.3),
                                    ),
                                  ),
                                  child: Text(
                                    'Completed',
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      color: const Color(0xFF4CAF50),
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
                    },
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