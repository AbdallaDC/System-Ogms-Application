
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:iconsax/iconsax.dart';

import 'package:online_garage_management_system/client/booking_screen.dart';
import 'package:online_garage_management_system/model/services_model.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:online_garage_management_system/services/services_api.dart';
import 'package:online_garage_management_system/services/vehicles_service.dart';


import 'package:skeletonizer/skeletonizer.dart';

class ClientServicesScreen extends StatefulWidget {
  const ClientServicesScreen({super.key});

  @override
  State<ClientServicesScreen> createState() => _ClientServicesScreenState();
}

class _ClientServicesScreenState extends State<ClientServicesScreen> {
  int _currentTab = 0;
  bool _isLoading = false;

  List<ServiceModel> _services = [];

  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  Future<void> _loadServices() async {
    setState(() => _isLoading = true);
    try {
      final servicesApi = ServicesApi();
      _services = await servicesApi.fetchServices();
    } catch (e) {
      debugPrint("Error fetching services: $e");
    }
    setState(() => _isLoading = false);
  }

  void _showBookingForm(ServiceModel service) async {
    final userData = await AuthServices().getUserData();
    final userId = userData?['_id'];
    final vehicleList = await MyVehiclesService().fetchMyVehicles();

    String? selectedVehicleId;
    DateTime? selectedDate;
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
            icon: Icon(
              Iconsax.search_normal,
              size: 22.sp,
              color: Colors.grey.shade600,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            // Filter Tabs (simplified since we only have basic fields)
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
                  _buildTabItem('Popular', 1),
                  _buildDivider(),
                  _buildTabItem('Affordable', 2),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            // Services List
            Expanded(
              child: Skeletonizer(
                enabled: _isLoading,
                child: ListView.separated(
                  itemCount: _isLoading ? 4 : _services.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12.h),
                  itemBuilder: (_, index) {
                    final service =
                        _isLoading
                            ? ServiceModel(
                              serviceName: "",
                              description: "",
                              price: 0,
                            )
                            : _services[index];
                    return _buildServiceCard(service);
                  },
                ),
              ),
            ),
          ],
        ),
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
                  child: Icon(
                    Iconsax.setting_2,
                    size: 20.sp,
                    color: Colors.blue,
                  ),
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
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  final userData = await AuthServices().getUserData();
                  final userId = userData?['_id'];

                  if (userId == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'User ID not found. Please log in again.',
                        ),
                      ),
                    );
                    return;
                  }

                  try {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder:
                          (_) => const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                    );

                    await ServicesApi().createBooking(
                      userId,
                      service.id!,
                    ); // ✅ USE createBooking

                    Navigator.pop(context); // close loader

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Booking created successfully!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Colors.green,
                      ),
                    );

                    // Optional: Navigate to MyBookings
                    Future.delayed(Duration(milliseconds: 500), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ClientBookingScreen(),
                        ),
                      );
                    });
                  } catch (e) {
                    Navigator.pop(context); // close loader
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Failed to create booking: $e'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },

                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4.r),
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
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(
                Iconsax.document_text,
                size: 14.sp,
                color: Colors.grey.shade500,
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  service.description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        margin: EdgeInsets.symmetric(horizontal: 2.w),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [
                    Color(0xFF1976D2),
                    Color(0xFF2196F3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [
                    Colors.grey.shade100,
                    Colors.grey.shade100,
                  ],
                ),
          borderRadius: BorderRadius.circular(6.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF1976D2).withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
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
}
