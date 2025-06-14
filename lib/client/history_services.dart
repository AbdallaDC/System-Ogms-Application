
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:online_garage_management_system/model/payment_model.dart';
// import 'package:online_garage_management_system/services/history_services.dart';

// class HistoryServicesScreen extends StatefulWidget {
//   const HistoryServicesScreen({super.key});

//   @override
//   State<HistoryServicesScreen> createState() => _HistoryServicesScreenState();
// }

// class _HistoryServicesScreenState extends State<HistoryServicesScreen> {
//   int _selectedTab = 0;

//   List<PaymentModel> _allHistory = [];
// bool _isLoading = true;

// @override
// void initState() {
//   super.initState();
//   _loadHistory();
// }

// Future<void> _loadHistory() async {
//   setState(() => _isLoading = true);
//   try {
//     _allHistory = await HistoryService().fetchPaymentHistory();
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
//   } finally {
//     setState(() => _isLoading = false);
//   }
// }


//   // final List<Map<String, dynamic>> _historyList = [
//   //   {
//   //     'date': '2025-06-10',
      
//   //     'service': 'Oil Change',
//   //     'method': 'EVC Plus',
//   //     'amount': 15.0,
//   //     'status': 'paid',
//   //   },
//   //   {
//   //     'date': '2025-06-01',
//   //     'service': 'Brake Check',
//   //     'method': 'Zaad',
//   //     'amount': 12.5,
//   //     'status': 'failed',
//   //   },
//   // ];

//   List<Map<String, dynamic>> get _filteredList {
//     if (_selectedTab == 1) {
//       return _historyList.where((item) => item['status'] == 'paid').toList();
//     } else if (_selectedTab == 2) {
//       return _historyList.where((item) => item['status'] == 'failed').toList();
//     }
//     return _historyList;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text('Service History', style: TextStyle(fontSize: 16.sp)),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//         child: Column(
//           children: [
//             _buildTabBar(),
//             SizedBox(height: 16.h),
//             Expanded(
//               child: _filteredList.isEmpty
//                   ? Center(child: Text('No transactions found'))
//                   : ListView.separated(
//                       itemCount: _filteredList.length,
//                       separatorBuilder: (_, __) => SizedBox(height: 12.h),
//                       itemBuilder: (_, index) => _buildCard(_filteredList[index]),
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTabBar() {
//     return Container(
//       height: 40.h,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         children: [
//           _buildTab('All', 0),
//           _buildDivider(),
//           _buildTab('Paid', 1),
//           _buildDivider(),
//           _buildTab('Failed', 2),
//         ],
//       ),
//     );
//   }

//   Widget _buildTab(String label, int index) {
//     final isSelected = _selectedTab == index;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => _selectedTab = index),
//         child: Container(
//           decoration: BoxDecoration(
//             color: isSelected ? Colors.blue.withOpacity(0.1) : null,
//             borderRadius: BorderRadius.circular(6.r),
//           ),
//           alignment: Alignment.center,
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//               color: isSelected ? Colors.blue : Colors.grey.shade600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDivider() => Container(width: 1.w, height: 20.h, color: Colors.grey.shade200);

//   Widget _buildCard(Map<String, dynamic> item) {
//     final statusColor = item['status'] == 'paid'
//         ? Colors.green
//         : Colors.red;

//     return Container(
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(item['service'], style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//           SizedBox(height: 6.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('Date: ${item['date']}', style: TextStyle(color: Colors.grey.shade600, fontSize:   12,)),

//               Text('Date: ${item['date']}', style: TextStyle(color: Colors.grey.shade600, fontSize: 12.sp)),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                 decoration: BoxDecoration(
//                   color: statusColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(4.r),
//                 ),
//                 child: Text(
//                   item['status'].toString().toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 10.sp,
//                     color: statusColor,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('Method: ${item['method']}', style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
//               Text('\$${item['amount'].toStringAsFixed(2)}', style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(6.r),
          ),
          alignment: Alignment.center,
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
    padding: EdgeInsets.all(16.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(serviceName,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
        SizedBox(height: 6.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Date: $formattedDate',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12.sp)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                (payment.status ?? 'unknown').toUpperCase(),
                style: TextStyle(
                  fontSize: 10.sp,
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Method: $paymentMethod',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
            Text('\$${amount.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    ),
  );
}
}