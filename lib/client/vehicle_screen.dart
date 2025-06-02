

// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:iconsax/iconsax.dart';
// // import 'package:online_garage_management_system/auth/login_screen.dart';
// // import 'package:online_garage_management_system/model/vehicle_model.dart';
// // import 'package:online_garage_management_system/services/vehicles_service.dart';
// // import 'package:online_garage_management_system/services/auth_services.dart';

// // class ClientVehiclesScreen extends StatefulWidget {
// //   const ClientVehiclesScreen({super.key});

// //   @override
// //   State<ClientVehiclesScreen> createState() => _ClientVehiclesScreenState();
// // }

// // class _ClientVehiclesScreenState extends State<ClientVehiclesScreen> {
// //   final _makeController = TextEditingController();
// //   final _modelController = TextEditingController();
// //   final _yearController = TextEditingController();
// //   final _plateController = TextEditingController();

// //   late final AuthServices _authService;
// //   late final MyVehiclesService _vehiclesService;
  
// //   List<VehicleModel> _vehicles = [];
// //   bool _isLoading = false;
// //   String? _errorMessage;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _authService = AuthServices();
// //     _vehiclesService = MyVehiclesService(authService: _authService);
// //     _fetchVehicles();
// //   }

// //   @override
// //   void dispose() {
// //     _makeController.dispose();
// //     _modelController.dispose();
// //     _yearController.dispose();
// //     _plateController.dispose();
// //     super.dispose();
// //   }

// //   Future<bool> _checkAuthentication() async {
// //     try {
// //       final isAuthenticated = await _authService.isLoggedIn();
// //       if (!isAuthenticated) {
// //         setState(() {
// //           _errorMessage = 'You are not logged in! Please log in to get access.';
// //         });
// //       }
// //       return isAuthenticated;
// //     } catch (e) {
// //       setState(() {
// //         _errorMessage = 'Error checking authentication status';
// //       });
// //       return false;
// //     }
// //   }
// //   Future<void> _fetchVehicles() async {
// //     if (!mounted) return;
    
// //     setState(() {
// //       _isLoading = true;
// //       _errorMessage = null;
// //     });

// //     try {
// //       final isAuthenticated = await _checkAuthentication();
// //       if (!isAuthenticated) return;

// //       final vehicles = await _vehiclesService.fetchMyVehicles();
// //       if (!mounted) return;
      
// //       setState(() {
// //         _vehicles = vehicles;
// //         if (vehicles.isEmpty) {
// //           _errorMessage = 'No vehicles found';
// //         }
// //       });
// //     } catch (e) {
// //       debugPrint('Error fetching vehicles: $e');
// //       if (!mounted) return;
      
// //       setState(() {
// //         _errorMessage = e.toString().contains('Session expired')
// //             ? 'Session expired. Please login again'
// //             : 'Failed to load vehicles';
// //       });

// //       if (e.toString().contains('Session expired')) {
// //         _showLoginPrompt();
// //       }
// //     } finally {
// //       if (mounted) {
// //         setState(() => _isLoading = false);
// //       }
// //     }
// //   }

// //   void _showLoginPrompt() {
// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: const Text('Session Expired'),
// //         content: const Text('Your session has expired. Please log in again to continue.'),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Navigator.pop(context),
// //             child: const Text('Cancel'),
// //           ),
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
// //              // Navigator.pushReplacementNamed(context, '/login');
// //             },
// //             child: const Text('Login'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //   Future<void> _addVehicle() async {
// //     if (_makeController.text.isEmpty || 
// //         _modelController.text.isEmpty || 
// //         _yearController.text.isEmpty) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('Please fill all required fields')),
// //       );
// //       return;
// //     }

// //     try {
// //       final year = int.tryParse(_yearController.text);
// //       if (year == null) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text('Please enter a valid year')),
// //         );
// //         return;
// //       }

// //       setState(() => _isLoading = true);
// //       final result = await _vehiclesService.createVehicle(
// //         make: _makeController.text,
// //         model: _modelController.text,
// //         year: year,
// //       );

// //       if (result['success'] == true) {
// //         _makeController.clear();
// //         _modelController.clear();
// //         _yearController.clear();
// //         _plateController.clear();
// //         await _fetchVehicles();
// //         if (mounted) {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             SnackBar(content: Text(result['message'] ?? 'Vehicle added successfully')),
// //           );
// //         }
// //       } else {
// //         if (mounted) {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             SnackBar(content: Text(result['message'] ?? 'Failed to add vehicle')),
// //           );
// //         }
// //       }
// //     } catch (e) {
// //       debugPrint('Error adding vehicle: $e');
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text('Failed to add vehicle: ${e.toString().replaceAll('Exception: ', '')}')),
// //         );
// //       }
// //     } finally {
// //       if (mounted) {
// //         setState(() => _isLoading = false);
// //       }
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         title: Text(
// //           'My Vehicles',
// //           style: TextStyle(
// //             fontSize: 16.sp,
// //             fontWeight: FontWeight.w400,
// //             color: Colors.grey.shade800,
// //           ),
// //         ),
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: Icon(Iconsax.add, size: 22.sp, color: const Color(0xFF4361EE)),
// //             onPressed: () async {
// //               final isAuthenticated = await _checkAuthentication();
// //               if (!isAuthenticated) {
// //                 ScaffoldMessenger.of(context).showSnackBar(
// //                   SnackBar(content: Text(_errorMessage ?? 'Please login to add vehicles')),
// //                 );
// //                 return;
// //               }
// //               _showAddVehicleModal(context);
// //             },
// //           ),
// //         ],
// //       ),
// //       body: RefreshIndicator(
// //         onRefresh: _fetchVehicles,
// //         child: _isLoading
// //             ? const Center(child: CircularProgressIndicator())
// //             : Padding(
// //                 padding: EdgeInsets.symmetric(horizontal: 16.sp),
// //                 child: Column(
// //                   children: [
// //                     if (_errorMessage != null)
// //                       Padding(
// //                         padding: EdgeInsets.symmetric(vertical: 8.h),
// //                         child: Text(
// //                           _errorMessage!,
// //                           style: TextStyle(
// //                             fontSize: 14.sp,
// //                             color: _errorMessage!.contains('expired') 
// //                                 ? Colors.orange 
// //                                 : Colors.red,
// //                           ),
// //                           textAlign: TextAlign.center,
// //                         ),
// //                       ),
// //                     if (_vehicles.isEmpty)
// //                       Expanded(
// //                         child: Center(
// //                           child: Column(
// //                             mainAxisSize: MainAxisSize.min,
// //                             children: [
// //                               Text(
// //                                 'No vehicles found',
// //                                 style: TextStyle(
// //                                   fontSize: 14.sp,
// //                                   color: Colors.grey.shade600,
// //                                 ),
// //                               ),
// //                               SizedBox(height: 8.h),
// //                               ElevatedButton(
// //                                 onPressed: _fetchVehicles,
// //                                 child: const Text('Retry'),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       )
// //                     else
// //                       Expanded(
// //                         child: ListView.separated(
// //                           itemCount: _vehicles.length,
// //                           separatorBuilder: (_, __) => SizedBox(height: 12.h),
// //                           itemBuilder: (_, index) => _buildVehicleCard(_vehicles[index]),
// //                         ),
// //                       ),
// //                   ],
// //                 ),
// //               ),
// //       ),
// //     );
// //   }

// //   Widget _buildVehicleCard(VehicleModel vehicle) {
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
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 40.w,
// //             height: 40.h,
// //             decoration: BoxDecoration(
// //               color: const Color(0xFF4361EE).withOpacity(0.1),
// //               borderRadius: BorderRadius.circular(8.r),
// //             ),
// //             child: Center(
// //               child: Icon(
// //                 Iconsax.car,
// //                 size: 20.sp,
// //                 color: const Color(0xFF4361EE),
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 12.w),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   '${vehicle.make} ${vehicle.model}',
// //                   style: TextStyle(
// //                     fontSize: 14.sp,
// //                     fontWeight: FontWeight.w600,
// //                     color: Colors.grey.shade800,
// //                   ),
// //                 ),
// //                 SizedBox(height: 4.h),
// //                 Text(
// //                   '${vehicle.year}',
// //                   style: TextStyle(
// //                     fontSize: 12.sp,
// //                     color: Colors.grey.shade600,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           IconButton(
// //             icon: Icon(Iconsax.more, size: 20.sp, color: Colors.grey.shade600),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   void _showAddVehicleModal(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.white,
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
// //       ),
// //       builder: (context) => Padding(
// //         padding: EdgeInsets.only(
// //           bottom: MediaQuery.of(context).viewInsets.bottom,
// //           left: 16.w,
// //           right: 16.w,
// //           top: 24.h,
// //         ),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Text(
// //               'Add New Vehicle',
// //               style: TextStyle(
// //                 fontSize: 18.sp,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //             SizedBox(height: 24.h),
// //             _buildFormField(_makeController, 'Make', Iconsax.car),
// //             SizedBox(height: 16.h),
// //             _buildFormField(_modelController, 'Model', Iconsax.car),
// //             SizedBox(height: 16.h),
// //             _buildFormField(_yearController, 'Year', Iconsax.calendar, keyboardType: TextInputType.number),
// //             SizedBox(height: 24.h),
// //             SizedBox(
// //               width: double.infinity,
// //               height: 48.h,
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFF4361EE),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(12.r),
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   Navigator.pop(context);
// //                   _addVehicle();
// //                 },
// //                 child: Text(
// //                   'Add Vehicle',
// //                   style: TextStyle(fontSize: 14.sp),
// //                 ),
// //               ),
// //             ),
// //             SizedBox(height: 16.h),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildFormField(TextEditingController controller, String label, IconData icon, 
// //       {TextInputType keyboardType = TextInputType.text}) {
// //     return TextFormField(
// //       controller: controller,
// //       keyboardType: keyboardType,
// //       decoration: InputDecoration(
// //         labelText: label,
// //         prefixIcon: Icon(icon, size: 18.sp),
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(12.r),
// //           borderSide: BorderSide(color: Colors.grey.shade300),
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/auth/login_screen.dart';
// import 'package:online_garage_management_system/model/vehicle_model.dart';
// import 'package:online_garage_management_system/services/vehicles_service.dart';
// import 'package:online_garage_management_system/services/auth_services.dart';

// class ClientVehiclesScreen extends StatefulWidget {
//   const ClientVehiclesScreen({super.key});

//   @override
//   State<ClientVehiclesScreen> createState() => _ClientVehiclesScreenState();
// }

// class _ClientVehiclesScreenState extends State<ClientVehiclesScreen> {
//   final _makeController = TextEditingController();
//   final _modelController = TextEditingController();
//   final _yearController = TextEditingController();
//   final _plateController = TextEditingController();

//   late final AuthServices _authService;
//   late final MyVehiclesService _vehiclesService;
  
//   List<VehicleModel> _vehicles = [];
//   bool _isLoading = false;
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     debugPrint('🚀 Initializing ClientVehiclesScreen');
//     _authService = AuthServices();
//     _vehiclesService = MyVehiclesService(authService: _authService);
//     _fetchVehicles();
//   }

//   @override
//   void dispose() {
//     _makeController.dispose();
//     _modelController.dispose();
//     _yearController.dispose();
//     _plateController.dispose();
//     debugPrint('♻️ Disposing ClientVehiclesScreen');
//     super.dispose();
//   }

//   Future<bool> _checkAuthentication() async {
//     try {
//       debugPrint('🔐 Checking authentication status...');
//       final isAuthenticated = await _authService.isLoggedIn();
//       if (!isAuthenticated) {
//         debugPrint('🔴 User not authenticated');
//         setState(() {
//           _errorMessage = 'You are not logged in! Please log in to get access.';
//         });
//       } else {
//         debugPrint('🟢 User is authenticated');
//       }
//       return isAuthenticated;
//     } catch (e) {
//       debugPrint('💥 Error checking authentication: $e');
//       setState(() {
//         _errorMessage = 'Error checking authentication status';
//       });
//       return false;
//     }
//   }

//   // Future<void> _fetchVehicles() async {
//   //   if (!mounted) {
//   //     debugPrint('⏭️ Not mounted, skipping fetch');
//   //     return;
//   //   }
    
//   //   debugPrint('🔄 Starting vehicle fetch...');
//   //   setState(() {
//   //     _isLoading = true;
//   //     _errorMessage = null;
//   //   });

//   //   try {
//   //     final isAuthenticated = await _checkAuthentication();
//   //     if (!isAuthenticated) {
//   //       debugPrint('⏭️ Not authenticated, aborting fetch');
//   //       return;
//   //     }

//   //     debugPrint('📡 Fetching vehicles from service...');
//   //     final vehicles = await _vehiclesService.fetchMyVehicles();
//   //     if (!mounted) {
//   //       debugPrint('⏭️ Not mounted after fetch, skipping update');
//   //       return;
//   //     }
      
//   //     debugPrint('✅ Received ${vehicles.length} vehicles');
//   //     setState(() {
//   //       _vehicles = vehicles;
//   //       if (vehicles.isEmpty) {
//   //         _errorMessage = 'No vehicles found';
//   //         debugPrint('ℹ️ No vehicles found');
//   //       }
//   //     });
//   //   } catch (e) {
//   //     debugPrint('🔥 Error fetching vehicles: $e');
//   //     if (!mounted) {
//   //       debugPrint('⏭️ Not mounted after error, skipping update');
//   //       return;
//   //     }
      
//   //     setState(() {
//   //       _errorMessage = e.toString().contains('Session expired')
//   //           ? 'Session expired. Please login again'
//   //           : 'Failed to load vehicles';
//   //     });

//   //     if (e.toString().contains('Session expired')) {
//   //       debugPrint('⏳ Session expired, showing login prompt');
//   //       _showLoginPrompt();
//   //     }
//   //   } finally {
//   //     if (mounted) {
//   //       debugPrint('🏁 Fetch completed, updating loading state');
//   //       setState(() => _isLoading = false);
//   //     }
//   //   }
//   // }
// Future<void> _fetchVehicles() async {
//   setState(() {
//     _isLoading = true;
//     _errorMessage = null;
//   });

//   try {
//     final vehicles = await _vehiclesService.fetchMyVehicles();
//     setState(() {
//       _vehicles = vehicles;
//       if (vehicles.isEmpty) {
//         _errorMessage = 'No vehicles found';
//       }
//     });
//   } on Exception catch (e) {
//     setState(() {
//       _errorMessage = e.toString().contains('Endpoint not found')
//           ? 'Server configuration error'
//           : 'Failed to load vehicles';
//     });
//   } finally {
//     setState(() => _isLoading = false);
//   }
// }
//   void _showLoginPrompt() {
//     debugPrint('🔄 Showing login prompt');
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Session Expired'),
//         content: const Text('Your session has expired. Please log in again to continue.'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               debugPrint('🚫 Login prompt cancelled');
//               Navigator.pop(context);
//             },
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               debugPrint('➡️ Navigating to login screen');
//               Navigator.pop(context);
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
//             },
//             child: const Text('Login'),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _addVehicle() async {
//     if (_makeController.text.isEmpty || 
//         _modelController.text.isEmpty || 
//         _yearController.text.isEmpty) {
//       debugPrint('🔴 Validation failed - empty fields');
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please fill all required fields')),
//       );
//       return;
//     }

//     try {
//       final year = int.tryParse(_yearController.text);
//       if (year == null) {
//         debugPrint('🔴 Invalid year format');
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Please enter a valid year')),
//         );
//         return;
//       }

//       debugPrint('🚀 Attempting to add vehicle...');
//       setState(() => _isLoading = true);
      
//       final result = await _vehiclesService.createVehicle(
//         make: _makeController.text,
//         model: _modelController.text,
//         year: year,
//       );

//       debugPrint('📊 Add vehicle result: ${result['success']}');
//       debugPrint('📊 Message: ${result['message']}');
      
//       if (result['success'] == true) {
//         debugPrint('🟢 Vehicle added successfully');
//         _makeController.clear();
//         _modelController.clear();
//         _yearController.clear();
//         _plateController.clear();
        
//         // Force refresh the list
//         await _fetchVehicles();
        
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(result['message'] ?? 'Vehicle added successfully')),
//           );
//         }
//       } else {
//         debugPrint('🔴 Failed to add vehicle: ${result['message']}');
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(result['message'] ?? 'Failed to add vehicle')),
//           );
//         }
//       }
//     } catch (e) {
//       debugPrint('💥 Error adding vehicle: $e');
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Failed to add vehicle: ${e.toString().replaceAll('Exception: ', '')}')),
//         );
//       }
//     } finally {
//       if (mounted) {
//         debugPrint('🏁 Add vehicle operation completed');
//         setState(() => _isLoading = false);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     debugPrint('🏗️ Building ClientVehiclesScreen UI');
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           'My Vehicles',
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w400,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Iconsax.add, size: 22.sp, color: const Color(0xFF4361EE)),
//             onPressed: () async {
//               debugPrint('➕ Add vehicle button pressed');
//               final isAuthenticated = await _checkAuthentication();
//               if (!isAuthenticated) {
//                 debugPrint('🔴 Not authenticated, showing error');
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(_errorMessage ?? 'Please login to add vehicles')),
//                 );
//                 return;
//               }
//               _showAddVehicleModal(context);
//             },
//           ),
//         ],
//       ),
//       body: RefreshIndicator(
//         onRefresh: _fetchVehicles,
//         child: _isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.sp),
//                 child: Column(
//                   children: [
//                     if (_errorMessage != null)
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 8.h),
//                         child: Text(
//                           _errorMessage!,
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: _errorMessage!.contains('expired') 
//                                 ? Colors.orange 
//                                 : Colors.red,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     if (_vehicles.isEmpty)
//                       Expanded(
//                         child: Center(
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Text(
//                                 'No vehicles found',
//                                 style: TextStyle(
//                                   fontSize: 14.sp,
//                                   color: Colors.grey.shade600,
//                                 ),
//                               ),
//                               SizedBox(height: 8.h),
//                               ElevatedButton(
//                                 onPressed: () {
//                                   debugPrint('🔄 Retry button pressed');
//                                   _fetchVehicles();
//                                 },
//                                 child: const Text('Retry'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     else
//                       Expanded(
//                         child: ListView.separated(
//                           itemCount: _vehicles.length,
//                           separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                           itemBuilder: (_, index) => _buildVehicleCard(_vehicles[index]),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildVehicleCard(VehicleModel vehicle) {
//     debugPrint('🖼️ Building vehicle card for ${vehicle.make} ${vehicle.model}');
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
//           )
//         ],
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 40.w,
//             height: 40.h,
//             decoration: BoxDecoration(
//               color: const Color(0xFF4361EE).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8.r),
//             ),
//             child: Center(
//               child: Icon(
//                 Iconsax.car,
//                 size: 20.sp,
//                 color: const Color(0xFF4361EE),
//               ),
//             ),
//           ),
//           SizedBox(width: 12.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   '${vehicle.make} ${vehicle.model}',
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   '${vehicle.year}',
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           IconButton(
//             icon: Icon(Iconsax.more, size: 20.sp, color: Colors.grey.shade600),
//             onPressed: () {
//               debugPrint('⚙️ More options pressed for vehicle ${vehicle.id}');
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAddVehicleModal(BuildContext context) {
//     debugPrint('🔼 Showing add vehicle modal');
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//       ),
//       builder: (context) => Padding(
//         padding: EdgeInsets.only(
//           bottom: MediaQuery.of(context).viewInsets.bottom,
//           left: 16.w,
//           right: 16.w,
//           top: 24.h,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'Add New Vehicle',
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             SizedBox(height: 24.h),
//             _buildFormField(_makeController, 'Make', Iconsax.car),
//             SizedBox(height: 16.h),
//             _buildFormField(_modelController, 'Model', Iconsax.car),
//             SizedBox(height: 16.h),
//             _buildFormField(_yearController, 'Year', Iconsax.calendar, keyboardType: TextInputType.number),
//             SizedBox(height: 24.h),
//             SizedBox(
//               width: double.infinity,
//               height: 48.h,
//               child:  ElevatedButton(
//                 onPressed: () {
//                   debugPrint('🚘 Add vehicle button pressed in modal');
//                   Navigator.pop(context);
//                   _addVehicle();
//                 },
//                 child: Text(
//                   'Add Vehicle',
//                   style: TextStyle(fontSize: 14.sp),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF4361EE),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
                
//               ),
//             ),
//             ),
            
//             SizedBox(height: 16.h),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFormField(TextEditingController controller, String label, IconData icon, 
//       {TextInputType keyboardType = TextInputType.text}) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, size: 18.sp),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12.r),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/auth/login_screen.dart';
import 'package:online_garage_management_system/model/vehicle_model.dart';
import 'package:online_garage_management_system/services/vehicles_service.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

class ClientVehiclesScreen extends StatefulWidget {
  const ClientVehiclesScreen({super.key});

  @override
  State<ClientVehiclesScreen> createState() => _ClientVehiclesScreenState();
}

class _ClientVehiclesScreenState extends State<ClientVehiclesScreen> {
  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  late final AuthServices _authService;
  late final MyVehiclesService _vehiclesService;
  
  List<VehicleModel> _vehicles = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _authService = AuthServices();
    _vehiclesService = MyVehiclesService(authService: _authService);
    _fetchVehicles();
  }

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  Future<void> _fetchVehicles() async {
    if (!mounted) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final isAuthenticated = await _authService.isLoggedIn();
      if (!isAuthenticated) {
        setState(() => _errorMessage = 'Please login to view vehicles');
        return;
      }

      final vehicles = await _vehiclesService.fetchMyVehicles();
      setState(() {
        _vehicles = vehicles;
        if (vehicles.isEmpty) {
          _errorMessage = 'No vehicles found';
        }
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().contains('Session expired')
            ? 'Session expired. Please login again'
            : 'Failed to load vehicles';
      });
      
      if (e.toString().contains('Session expired')) {
        _showLoginPrompt();
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showLoginPrompt() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Session Expired'),
        content: const Text('Your session has expired. Please log in again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(context, 
                MaterialPageRoute(builder: (context) => LoginScreen()));
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  Future<void> _addVehicle() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() => _isLoading = true);
      
      final year = int.tryParse(_yearController.text) ?? 0;
      final result = await _vehiclesService.createVehicle(
        make: _makeController.text,
        model: _modelController.text,
        year: year,
      );

      if (result['success'] == true) {
        _makeController.clear();
        _modelController.clear();
        _yearController.clear();
        await _fetchVehicles();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['message'])),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['message'])),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Vehicles'),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.add),
            onPressed: () => _showAddVehicleModal(context),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _fetchVehicles,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: EdgeInsets.all(16.sp),
                child: Column(
                  children: [
                    if (_errorMessage != null)
                      Text(_errorMessage!,
                        style: TextStyle(color: Colors.red)),
                    
                    if (_vehicles.isEmpty && _errorMessage == null)
                      const Expanded(
                        child: Center(child: Text('No vehicles found')),
                      )
                    else
                      Expanded(
                        child: ListView.builder(
                          itemCount: _vehicles.length,
                          itemBuilder: (_, index) => _VehicleCard(
                            vehicle: _vehicles[index],
                            onDelete: () => _fetchVehicles(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
      ),
    );
  }

  void _showAddVehicleModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.w,
          right: 16.w,
          top: 24.h,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Add New Vehicle',
                style: TextStyle(fontSize: 18.sp)),
              
              SizedBox(height: 24.h),
              TextFormField(
                controller: _makeController,
                decoration: const InputDecoration(
                  labelText: 'Make',
                  prefixIcon: Icon(Iconsax.car)),
                validator: (value) => 
                  value?.isEmpty ?? true ? 'Required field' : null,
              ),
              
              SizedBox(height: 16.h),
              TextFormField(
                controller: _modelController,
                decoration: const InputDecoration(
                  labelText: 'Model',
                  prefixIcon: Icon(Iconsax.car)),
                validator: (value) => 
                  value?.isEmpty ?? true ? 'Required field' : null,
              ),
              
              SizedBox(height: 16.h),
              TextFormField(
                controller: _yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Year',
                  prefixIcon: Icon(Iconsax.calendar)),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Required field';
                  if (int.tryParse(value!) == null) return 'Enter valid year';
                  return null;
                },
              ),
              
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: _addVehicle,
                child: const Text('Add Vehicle'),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  final VehicleModel vehicle;
  final VoidCallback onDelete;

  const _VehicleCard({
    required this.vehicle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Iconsax.car),
        title: Text('${vehicle.make} ${vehicle.model}'),
        subtitle: Text('Year: ${vehicle.year}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () async {
            // Add delete functionality here
            // await _vehiclesService.deleteVehicle(vehicle.id);
            onDelete();
          },
        ),
      ),
    );
  }
}