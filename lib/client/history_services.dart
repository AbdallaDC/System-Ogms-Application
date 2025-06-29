


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/model/payment_model.dart';
import 'package:online_garage_management_system/services/history_services.dart';



class HistoryServicesScreen extends StatefulWidget {
  const HistoryServicesScreen({super.key});

  @override
  State<HistoryServicesScreen> createState() => _HistoryServicesScreenState();
}

class _HistoryServicesScreenState extends State<HistoryServicesScreen> {
  int _selectedTab = 0;
  List<PaymentModel> _allHistory = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }
Future<void> _loadHistory() async {
  setState(() {
    _isLoading = true;
    _errorMessage = '';
  });
  try {
    final history = await HistoryServices().fetchUserHistory();
    setState(() => _allHistory = history);
  } catch (e) {
    final errorMsg = e.toString().contains('Invalid _id') 
        ? 'Authentication error. Please login again.'
        : e.toString();
    setState(() => _errorMessage = errorMsg);
  } finally {
    setState(() => _isLoading = false);
  }
}
  List<PaymentModel> get _filteredHistory {
    if (_selectedTab == 1) {
      return _allHistory.where((item) => item.status == 'paid').toList();
    } else if (_selectedTab == 2) {
      return _allHistory.where((item) => item.status == 'failed').toList();
    }
    return _allHistory;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Service History', style: TextStyle(fontSize: 16.sp)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            _buildTabBar(),
            SizedBox(height: 16.h),
            if (_isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (_errorMessage.isNotEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_errorMessage),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed: _loadHistory,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            else if (_filteredHistory.isEmpty)
              const Expanded(child: Center(child: Text('No transactions found')))
            else
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _loadHistory,
                  child: ListView.separated(
                    itemCount: _filteredHistory.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (_, index) =>
                        _buildPaymentCard(_filteredHistory[index]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          _buildTab('All', 0),
          _buildDivider(),
          _buildTab('Paid', 1),
          _buildDivider(),
          _buildTab('Failed', 2),
        ],
      ),
    );
  }


Widget _buildTab(String label, int index) {
  final isSelected = _selectedTab == index;
  return Expanded(
    child: GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 2.w),
        decoration: BoxDecoration(
          gradient: isSelected 
              ? const LinearGradient(
                  colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : null,
          borderRadius: BorderRadius.circular(8.r),
          border: isSelected
              ? null
              : Border.all(color: Colors.grey.shade300),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: isSelected ? FontWeight.w300 : FontWeight.w300,
            color: isSelected ? Colors.white : Colors.grey.shade700,
            letterSpacing: 0.3,
          ),
        ),
      ),
    ),
  );
}
  Widget _buildDivider() =>
      Container(width: 1.w, height: 20.h, color: Colors.grey.shade200);




Widget _buildPaymentCard(PaymentModel payment) {
  final statusColor = payment.status == 'paid' ? Colors.green : Colors.red;
  final formattedDate = payment.date ?? 'Date not available';
  final serviceName = payment.serviceName ?? 'Unknown Service';
  final paymentMethod = payment.paymentMethod ?? 'Unknown Method';
  final amount = payment.amount ?? 0.0;

  return Container(
    margin: EdgeInsets.only(bottom: 16.h),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with service name
              Text(
                serviceName,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8.h),
              
              // Status and date row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Iconsax.calendar,
                        size: 16.w,
                        color: Colors.grey.shade600,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        formattedDate,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5.r),
                      border: Border.all(
                        color: statusColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      (payment.status ?? 'unknown').toLowerCase(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: statusColor,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        // Divider
        Divider(height: 1.h, color: Colors.grey.shade100),
        
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Payment details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payment method',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        paymentMethod,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Amount paid',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '\$${amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1976D2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
}