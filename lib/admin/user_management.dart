// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';

// class UserManagementScreen extends StatefulWidget {

//   const UserManagementScreen({super.key});

//   @override
//   State<UserManagementScreen> createState() => _UserManagementScreenState();
// }

// class _UserManagementScreenState extends State<UserManagementScreen> {
//   int _currentTab = 0;

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: EdgeInsets.all(16.sp),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "User Management",
//                 style: TextStyle(
//                   fontSize: 24.sp,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey.shade800,
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(Iconsax.add, size: 24.sp),
//                 onPressed: () {},
//               ),
//             ],
//           ),
//           SizedBox(height: 16.h),
//           _buildUserStats(),
//           SizedBox(height: 24.h),
//           _buildUserTypeTabs(),
//           SizedBox(height: 16.h),
//           _buildUsersList(),
//         ],
//       ),
//     );
//   }

//   Widget _buildUserStats() {
//     return Row(
//       children: [
//         _buildUserStatCard("Admins", "3", const Color(0xFF4361EE)),
//         SizedBox(width: 12.w),
//         _buildUserStatCard("Mechanics", "8", const Color(0xFF3A0CA3)),
//         SizedBox(width: 12.w),
//         _buildUserStatCard("Customers", "42", const Color(0xFF7209B7)),
//       ],
//     );
//   }

//   // Widget _buildUserStatCard(String title, String value, Color color) {
// Widget _buildUserStatCard(String title, String value, Color baseColor) {
//   // Create sophisticated gradient colors
//   final gradientColors = [
//     HSLColor.fromColor(baseColor).withLightness(0.4).toColor(),
//     HSLColor.fromColor(baseColor).withLightness(0.3).toColor(),
//     HSLColor.fromColor(baseColor).withLightness(0.2).toColor(),
//   ];

//   return Expanded(
//     child: Container(
//       margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18.r),
//         gradient: LinearGradient(
//           colors: gradientColors,
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           stops: [0.0, 0.5, 1.0],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: baseColor.withOpacity(0.3),
//             blurRadius: 15,
//             spreadRadius: 0,
//             offset: Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           // Decorative elements
//           Positioned(
//             right: -20.w,
//             top: -20.h,
//             child: Container(
//               width: 80.w,
//               height: 80.h,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08),
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ),
//           Positioned(
//             left: 10.w,
//             bottom: 10.h,
//             child: Icon(
//               _getIconForTitle(title),
//               size: 40.sp,
//               color: Colors.white.withOpacity(0.15),
//             ),
//           ),
          
//           // Content
//           Padding(
//             padding: EdgeInsets.all(16.sp),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white.withOpacity(0.9),
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 SizedBox(height: 8.h),
//                 Text(
//                   value,
//                   style: TextStyle(
//                     fontSize: 28.sp,
//                     fontWeight: FontWeight.w800,
//                     color: Colors.white,
//                     height: 0.9,
//                     shadows: [
//                       Shadow(
//                         color: Colors.black.withOpacity(0.2),
//                         blurRadius: 2,
//                         offset: Offset(1, 1),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Container(
//                   height: 3.h,
//                   width: 32.w,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.5),
//                     borderRadius: BorderRadius.circular(3.r),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// IconData _getIconForTitle(String title) {
//   switch (title.toLowerCase()) {
//     case 'admins':
//       return Iconsax.security_user;
//     case 'mechanics':
//       return Iconsax.profile_2user;
//     case 'customers':
//       return Iconsax.user;
//     default:
//       return Iconsax.people;
//   }
// }

//   // Widget _buildUserTypeTabs() {
// Widget _buildUserTypeTabs() {
//   return Container(
//     height: 48.h,
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12.r),
//       border: Border.all(color: Colors.grey.shade200),
//     ),
//     child: Row(
//       children: [
//         _buildTabItem("All Users", 0),
//         _buildDivider(),
//         _buildTabItem("Admins", 1),
//         _buildDivider(),
//         _buildTabItem("Mechanics", 2),
//         _buildDivider(),
//         _buildTabItem("Customers", 3),
//       ],
//     ),
//   );
// }

// Widget _buildTabItem(String label, int index) {
//   final isSelected = _currentTab == index;
//   return Expanded(
//     child: GestureDetector(
//       onTap: () => setState(() => _currentTab = index),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: isSelected
//               ? LinearGradient(
//                   colors: [
//                     const Color(0xFF4361EE).withOpacity(0.8),
//                     const Color(0xFF3A0CA3).withOpacity(0.9),
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 )
//               : null,
//           borderRadius: BorderRadius.circular(10.r),
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
//               color: isSelected ? Colors.white : Colors.grey.shade700,
//               letterSpacing: 0.5,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }

// Widget _buildDivider() {
//   return Container(
//     width: 1.w,
//     height: 24.h,
//     color: Colors.grey.shade200,
//   );
// }

//   Widget _buildUsersList() {
//     return Column(
//       children: List.generate(5, (index) => _buildUserItem(index)),
//     );
//   }

//   Widget _buildUserItem(int index) {
//     final users = [
//       {'name': 'John Smith', 'email': 'john@garage.com', 'role': 'Admin', 'status': 'Active'},
//       {'name': 'Sarah Johnson', 'email': 'sarah@garage.com', 'role': 'Mechanic', 'status': 'Active'},
//       {'name': 'Mike Brown', 'email': 'mike@customer.com', 'role': 'Customer', 'status': 'Active'},
//       {'name': 'Emily Davis', 'email': 'emily@customer.com', 'role': 'Customer', 'status': 'Inactive'},
//       {'name': 'David Wilson', 'email': 'david@garage.com', 'role': 'Mechanic', 'status': 'Active'},
//     ];

//     return Container(
//       margin: EdgeInsets.only(bottom: 12.h),
//       padding: EdgeInsets.all(16.sp),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 24.r,
//             backgroundColor: const Color(0xFF4361EE).withOpacity(0.1),
//             child: Text(
//               users[index]['name']!.substring(0, 1),
//               style: TextStyle(
//                 color: const Color(0xFF4361EE),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16.sp,
//               ),
//             ),
//           ),
//           SizedBox(width: 12.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   users[index]['name']!,
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   users[index]['email']!,
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//             decoration: BoxDecoration(
//               color: _getRoleColor(users[index]['role']!).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(4.r),
//             ),
//             child: Text(
//               users[index]['role']!,
//               style: TextStyle(
//                 fontSize: 10.sp,
//                 color: _getRoleColor(users[index]['role']!),
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           IconButton(
//             icon: Icon(Iconsax.more, size: 20.sp),
//             onPressed: () {},
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getRoleColor(String role) {
//     switch (role) {
//       case 'Admin':
//         return const Color(0xFF4361EE);
//       case 'Mechanic':
//         return const Color(0xFF3A0CA3);
//       case 'Customer':
//         return const Color(0xFF7209B7);
//       default:
//         return Colors.grey;
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  int _currentTab = 0;
  final List<Map<String, dynamic>> _users = [
  {
    'id': 'USR-001',
    'name': 'Abdiaziiz',
    'email': 'abdiaziiz@garage.com',
    'role': 'Admin',
    'status': 'Active',
    'joinDate': '2023-01-15',
  },
  {
    'id': 'USR-002',
    'name': 'Abukar',
    'email': 'abukar@garage.com',
    'role': 'Mechanic',
    'status': 'Active',
    'joinDate': '2023-02-20',
  },
  {
    'id': 'USR-003',
    'name': 'Mohamed',
    'email': 'mohamed@customer.com',
    'role': 'Customer',
    'status': 'Active',
    'joinDate': '2023-03-10',
  },
  {
    'id': 'USR-004',
    'name': 'Hamda',
    'email': 'hamda@customer.com',
    'role': 'Customer',
    'status': 'Inactive',
    'joinDate': '2023-04-05',
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          'User Management',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewUserModal(context),
        backgroundColor: const Color(0xFF4361EE),
        child: const Icon(Iconsax.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: Column(
          children: [
            // Filter Tabs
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
                  _buildTabItem('Admins', 1),
                  _buildDivider(),
                  _buildTabItem('Mechanics', 2),
                  _buildDivider(),
                  _buildTabItem('Customers', 3),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Stats Cards
            Row(
              children: [
                _buildStatCard('Total', _users.length.toString(), const Color(0xFF4361EE)),
                SizedBox(width: 12.w),
                _buildStatCard('Admins', 
                  _users.where((u) => u['role'] == 'Admin').length.toString(), 
                  const Color(0xFF3A0CA3)),
                SizedBox(width: 12.w),
                _buildStatCard('Active', 
                  _users.where((u) => u['status'] == 'Active').length.toString(), 
                  const Color(0xFF4CC9F0)),
              ],
            ),
            SizedBox(height: 24.h),

            // User List
            Expanded(
              child: ListView.separated(
                itemCount: _users.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, index) => _buildUserCard(_users[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        height: 100.h,
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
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
                  color: _getRoleColor(user['role']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    _getRoleIcon(user['role']),
                    size: 20.sp,
                    color: _getRoleColor(user['role']),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['name'],
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      user['email'],
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    user['joinDate'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: _getStatusColor(user['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      user['status'],
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: _getStatusColor(user['status']),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Iconsax.profile_2user, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    user['role'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Iconsax.tag, size: 14.sp, color: Colors.grey.shade500),
                  SizedBox(width: 4.w),
                  Text(
                    user['id'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getRoleIcon(String role) {
    switch (role) {
      case 'Admin':
        return Iconsax.security_user;
      case 'Mechanic':
        return Iconsax.profile_2user;
      case 'Customer':
        return Iconsax.user;
      default:
        return Iconsax.user;
    }
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Admin':
        return const Color(0xFF4361EE);
      case 'Mechanic':
        return const Color(0xFF3A0CA3);
      case 'Customer':
        return const Color(0xFF7209B7);
      default:
        return Colors.grey;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return const Color(0xFF66BB6A);
      case 'Inactive':
        return const Color(0xFFEF5350);
      default:
        return Colors.grey;
    }
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _currentTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4361EE).withOpacity(0.1) : null,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFF4361EE) : Colors.grey.shade600,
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

  void _showNewUserModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.w,
          right: 16.w,
          top: 24.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'New User',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 24.h),
            _buildFormField('Full Name', Iconsax.user),
            SizedBox(height: 16.h),
            _buildFormField('Email', Iconsax.sms),
            SizedBox(height: 16.h),
            _buildFormField('Password', Iconsax.lock),
            SizedBox(height: 16.h),
            _buildRoleDropdown(),
            SizedBox(height: 16.h),
            _buildStatusDropdown(),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4361EE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  // Add user logic
                },
                child: Text(
                  'Create User',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField(String label, IconData icon) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildRoleDropdown() {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        labelText: 'Role',
        prefixIcon: Icon(Iconsax.profile_2user, size: 18.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      items: ['Admin', 'Mechanic', 'Customer'].map((String value) {
        return DropdownMenuItem(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (value) {},
      value: 'Customer',
    );
  }

  Widget _buildStatusDropdown() {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        labelText: 'Status',
        prefixIcon: Icon(Iconsax.activity, size: 18.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      items: ['Active', 'Inactive'].map((String value) {
        return DropdownMenuItem(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (value) {},
      value: 'Active',
    );
  }
}