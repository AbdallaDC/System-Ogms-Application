// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:iconsax/iconsax.dart';

// // class ClientServicesScreen extends StatefulWidget {
// //   const ClientServicesScreen({super.key});

// //   @override
// //   State<ClientServicesScreen> createState() => _ClientServicesScreenState();
// // }

// // class _ClientServicesScreenState extends State<ClientServicesScreen> {
// //   int _currentTab = 0;
// //   bool _isLoading = false;

// //   final List<Map<String, dynamic>> _services = [
// //     {
// //       "service_name": "Wash",
// //       "description": "Wash different type of cars",
// //       "price": 2.0,
// //     },
// //     {
// //       "service_name": "Oil Change",
// //       "description": "Full synthetic oil change with filter replacement",
// //       "price": 35.0,
// //     },
// //     {
// //       "service_name": "Tire Rotation",
// //       "description": "Rotate all four tires and check pressure",
// //       "price": 15.0,
// //     },
// //     {
// //       "service_name": "Brake Inspection",
// //       "description": "Complete brake system inspection",
// //       "price": 25.0,
// //     },
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         centerTitle: true,
// //         title: Text(
// //           'Our Services',
// //           style: TextStyle(
// //             fontSize: 16.sp,
// //             fontWeight: FontWeight.w300,
// //             letterSpacing: 0.5,
// //             color: Colors.grey.shade800,
// //           ),
// //         ),
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: Icon(Iconsax.search_normal, 
// //                       size: 22.sp, 
// //                       color: Colors.grey.shade600),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: EdgeInsets.symmetric(horizontal: 16.sp),
// //         child: Column(
// //           children: [
// //             SizedBox(height: 20.h),
// //             // Filter Tabs (simplified since we only have basic fields)
// //             Container(
// //               height: 40.h,
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(8.r),
// //                 border: Border.all(color: Colors.grey.shade200),
// //               ),
// //               child: Row(
// //                 children: [
// //                   _buildTabItem('All', 0),
// //                   _buildDivider(),
// //                   _buildTabItem('Popular', 1),
// //                   _buildDivider(),
// //                   _buildTabItem('Affordable', 2),
// //                 ],
// //               ),
// //             ),
// //             SizedBox(height: 16.h),
// //             // Services List
// //             Expanded(
// //               child: ListView.separated(
// //                 itemCount: _services.length,
// //                 separatorBuilder: (_, __) => SizedBox(height: 12.h),
// //                 itemBuilder: (_, index) => _buildServiceCard(_services[index]),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildServiceCard(Map<String, dynamic> service) {
// //     return Container(
// //       padding: EdgeInsets.all(16.sp),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12.r),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.withOpacity(0.05),
// //             blurRadius: 10,
// //             offset: const Offset(0, 4),
// //           ),
// //         ],
// //         border: Border.all(color: Colors.grey.shade200),
// //       ),
// //       child: Column(
// //         children: [
// //           Row(
// //             children: [
// //               Container(
// //                 width: 40.w,
// //                 height: 40.h,
// //                 decoration: BoxDecoration(
// //                   color: Colors.blue.withOpacity(0.1),
// //                   borderRadius: BorderRadius.circular(8.r),
// //                 ),
// //                 child: Center(
// //                   child: Icon(
// //                     Iconsax.setting_2,
// //                     size: 20.sp,
// //                     color: Colors.blue,
// //                   ),
// //                 ),
// //               ),
// //               SizedBox(width: 12.w),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       service['service_name'],
// //                       style: TextStyle(
// //                         fontSize: 14.sp,
// //                         fontWeight: FontWeight.w600,
// //                         color: Colors.grey.shade800,
// //                       ),
// //                     ),
// //                     SizedBox(height: 4.h),
// //                     Text(
// //                       '\$${service['price'].toStringAsFixed(2)}',
// //                       style: TextStyle(
// //                         fontSize: 12.sp,
// //                         color: Colors.grey.shade600,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Container(
// //                 padding: EdgeInsets.symmetric(
// //                   horizontal: 8.w, 
// //                   vertical: 4.h
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: Colors.blue.withOpacity(0.1),
// //                   borderRadius: BorderRadius.circular(4.r),
// //                 ),
// //                 child: Text(
// //                   'Book',
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: Colors.blue,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           SizedBox(height: 12.h),
// //           Divider(color: Colors.grey.shade200),
// //           SizedBox(height: 12.h),
// //           Row(
// //             children: [
// //               Icon(Iconsax.document_text, 
// //                    size: 14.sp, 
// //                    color: Colors.grey.shade500),
// //               SizedBox(width: 4.w),
// //               Expanded(
// //                 child: Text(
// //                   service['description'],
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: Colors.grey.shade600,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildTabItem(String label, int index) {
// //     final isSelected = _currentTab == index;
// //     return Expanded(
// //       child: GestureDetector(
// //         onTap: () => setState(() => _currentTab = index),
// //         child: Container(
// //           decoration: BoxDecoration(
// //             color: isSelected ? Colors.blue.withOpacity(0.1) : null,
// //             borderRadius: BorderRadius.circular(6.r),
// //           ),
// //           child: Center(
// //             child: Text(
// //               label,
// //               style: TextStyle(
// //                 fontSize: 12.sp,
// //                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
// //                 color: isSelected ? Colors.blue : Colors.grey.shade600,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDivider() {
// //     return Container(
// //       width: 1.w,
// //       height: 20.h,
// //       color: Colors.grey.shade200,
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/model/services_model.dart';
// import 'package:online_garage_management_system/services/services_api.dart';


// class ClientServicesScreen extends StatefulWidget {
//   const ClientServicesScreen({super.key});

//   @override
//   State<ClientServicesScreen> createState() => _ClientServicesScreenState();
// }

// class _ClientServicesScreenState extends State<ClientServicesScreen> {
//   int _currentTab = 0;
//   bool _isLoading = true;
//   List<ServiceModel> _services = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchServices();
//   }

//   Future<void> _fetchServices() async {
//     try {
//       final services = await ServiceApi().fetchServices();
//       setState(() {
//         _services = services;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() => _isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           'Our Services',
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w300,
//             letterSpacing: 0.5,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Iconsax.search_normal, size: 22.sp, color: Colors.grey.shade600),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
//           : Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.sp),
//               child: Column(
//                 children: [
//                   SizedBox(height: 20.h),
//                   _buildTabs(),
//                   SizedBox(height: 16.h),
//                   Expanded(
//                     child: ListView.separated(
//                       itemCount: _services.length,
//                       separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                       itemBuilder: (_, index) => _buildServiceCard(_services[index]),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }

//   Widget _buildTabs() {
//     return Container(
//       height: 40.h,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         children: [
//           _buildTabItem('All', 0),
//           _buildDivider(),
//           _buildTabItem('Popular', 1),
//           _buildDivider(),
//           _buildTabItem('Affordable', 2),
//         ],
//       ),
//     );
//   }

//   Widget _buildServiceCard(ServiceModel service) {
//     return Container(
//       padding: EdgeInsets.all(16.sp),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40.w,
//                 height: 40.h,
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: Center(
//                   child: Icon(Iconsax.setting_2, size: 20.sp, color: Colors.blue),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       service.serviceName,
//                       style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: Colors.grey.shade800),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       '\$${service.price.toStringAsFixed(2)}',
//                       style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(4.r),
//                 ),
//                 child: Text(
//                   'Book',
//                   style: TextStyle(fontSize: 12.sp, color: Colors.blue, fontWeight: FontWeight.w500),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 12.h),
//           Divider(color: Colors.grey.shade200),
//           SizedBox(height: 12.h),
//           Row(
//             children: [
//               Icon(Iconsax.document_text, size: 14.sp, color: Colors.grey.shade500),
//               SizedBox(width: 4.w),
//               Expanded(
//                 child: Text(
//                   service.description,
//                   style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabItem(String label, int index) {
//     final isSelected = _currentTab == index;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => _currentTab = index),
//         child: Container(
//           decoration: BoxDecoration(
//             color: isSelected ? Colors.blue.withOpacity(0.1) : null,
//             borderRadius: BorderRadius.circular(6.r),
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//                 color: isSelected ? Colors.blue : Colors.grey.shade600,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDivider() {
//     return Container(
//       width: 1.w,
//       height: 20.h,
//       color: Colors.grey.shade200,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/services_model.dart';
import 'package:online_garage_management_system/services/services_api.dart';

class ClientServicesScreen extends StatefulWidget {
  const ClientServicesScreen({super.key});

  @override
  State<ClientServicesScreen> createState() => _ClientServicesScreenState();
}

class _ClientServicesScreenState extends State<ClientServicesScreen> {
  int _currentTab = 0;
  late Future<List<ServiceModel>> _servicesFuture;
  final ServiceApi _serviceApi = ServiceApi();

  @override
  void initState() {
    super.initState();
    _servicesFuture = _fetchServices();
  }

  Future<List<ServiceModel>> _fetchServices() async {
    try {
      return await _serviceApi.fetchServices();
    } catch (e) {
      throw Exception('Failed to load services. Please try again later.');
    }
  }

  Future<void> _refreshServices() async {
    setState(() {
      _servicesFuture = _fetchServices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Our Services',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w300,
            letterSpacing: 0.5,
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
      body: RefreshIndicator(
        onRefresh: _refreshServices,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              _buildTabs(),
              SizedBox(height: 16.h),
              Expanded(
                child: FutureBuilder<List<ServiceModel>>(
                  future: _servicesFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                    } else if (snapshot.hasError) {
                      return _buildErrorState(snapshot.error.toString());
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return _buildEmptyState();
                    } else {
                      return _buildServicesList(snapshot.data!);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
          SizedBox(height: 16.h),
          Text(
            'Error loading services',
            style: TextStyle(fontSize: 16.sp, color: Colors.grey),
          ),
          SizedBox(height: 8.h),
          Text(
            error.replaceAll('Exception: ', ''),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey),
          ),
          SizedBox(height: 16.h),
          ElevatedButton(
            onPressed: _refreshServices,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.info_outline, size: 48.sp, color: Colors.blue),
          SizedBox(height: 16.h),
          Text(
            'No services available',
            style: TextStyle(fontSize: 16.sp, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesList(List<ServiceModel> services) {
    return ListView.separated(
      itemCount: services.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, index) => _buildServiceCard(services[index]),
    );
  }

  Widget _buildTabs() {
    return Container(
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
          _buildTabItem('Popular', 1),
          _buildDivider(),
          _buildTabItem('Affordable', 2),
        ],
      ),
    );
  }

  Widget _buildServiceCard(ServiceModel service) {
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
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(Iconsax.setting_2, size: 20.sp, color: Colors.blue),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.serviceName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '\$${service.price.toStringAsFixed(2)}',
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                child: Text(
                  'Book',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(Iconsax.document_text, size: 14.sp, color: Colors.grey.shade500),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  service.description,
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                ),
              ),
            ],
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
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.blue : Colors.grey.shade600,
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