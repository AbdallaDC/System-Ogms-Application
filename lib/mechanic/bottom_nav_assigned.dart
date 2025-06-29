import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:online_garage_management_system/auth/login_screen.dart';
import 'package:online_garage_management_system/mechanic/assigned_work.dart';
import 'package:online_garage_management_system/mechanic/completion_job.dart';
import 'package:online_garage_management_system/mechanic/mechanic_dashboard.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

class MechanicNavigation extends StatefulWidget {
  const MechanicNavigation({super.key});

  @override
  State<MechanicNavigation> createState() => _MechanicNavigationState();
}

class _MechanicNavigationState extends State<MechanicNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const MechanicDashboardScreen(),
    const AssignedWorkScreen(),
    CompletedJobsScreen(),
  ];

  final List<String> _titles = ['Dashboard', 'Assigned Work', 'Completed Jobs'];

  void _onSelectItem(int index) {
    Navigator.pop(context);
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black,
        ), // Hamburger icon color
        title: Text(
          _titles[_selectedIndex],
          style: TextStyle(
            fontSize: 15.sp,
            color: Colors.black,
            letterSpacing: 1,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: Colors.transparent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 25),
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(Iconsax.user, color: Color(0xFF4361EE)),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Mechanic Panel',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
              _buildDrawerItem(
                icon: Iconsax.category,
                title: 'Dashboard',
                index: 0,
              ),
              _buildDrawerItem(
                icon: Iconsax.task_square,
                title: 'Assigned Work',
                index: 1,
              ),
              _buildDrawerItem(
                icon: Iconsax.tick_square,
                title: 'Completed Jobs',
                index: 2,
              ),
              SizedBox(height: 15),
              const Divider(color: Colors.white54, height: 1),
              SizedBox(height: 10),
              //               ListTile(
              //   leading: const Icon(Iconsax.logout, color: Colors.white),
              //   title: const Text('Logout', style: TextStyle(color: Colors.white)),
              //   onTap: () async {
              //     final shouldLogout = await showDialog<bool>(
              //       context: context,
              //       builder: (context) => AlertDialog(
              //         title: const Text('Confirm Logout'),
              //         content: const Text('Are you sure you want to logout?'),
              //         actions: [
              //           TextButton(
              //             onPressed: () => Navigator.pop(context, false),
              //             child: const Text('Cancel'),
              //           ),
              //           TextButton(
              //             onPressed: () => Navigator.pop(context, true),
              //             child: const Text('Logout'),
              //           ),
              //         ],
              //       ),
              //     );

              //     if (shouldLogout == true) {
              //       final auth = AuthServices();
              //       await auth.logout();

              //       if (context.mounted) {
              //         Navigator.pushAndRemoveUntil(
              //           context,
              //           MaterialPageRoute(builder: (_) => const LoginScreen()),
              //           (route) => false,
              //         );
              //       }
              //     }
              //   },
              // ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Iconsax.logout,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                title: const Text(
                  'Logout',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: const Icon(
                  Iconsax.arrow_right_3,
                  color: Colors.white70,
                  size: 18,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                onTap: () async {
                  final shouldLogout = await showDialog<bool>(
                    context: context,
                    barrierDismissible: true,
                    builder:
                        (context) => Dialog(
                          backgroundColor: Colors.transparent,
                          insetPadding: const EdgeInsets.all(24),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1976D2),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Iconsax.logout,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'Confirm Logout',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: const Text(
                                    'Are you sure you want to logout from your account?',
                                    style: TextStyle(fontSize: 15),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    20,
                                    0,
                                    20,
                                    20,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor:
                                                Colors.grey.shade700,
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 14,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            side: BorderSide(
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                          onPressed:
                                              () =>
                                                  Navigator.pop(context, false),
                                          child: const Text('Cancel'),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: FilledButton(
                                          style: FilledButton.styleFrom(
                                            foregroundColor: Colors.white,
                                            backgroundColor: const Color(
                                              0xFF1976D2,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 14,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          onPressed:
                                              () =>
                                                  Navigator.pop(context, true),
                                          child: const Text('Logout'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                  );

                  if (shouldLogout == true) {
                    final auth = AuthServices();
                    await auth.logout();

                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
      body: _screens[_selectedIndex],
      backgroundColor: Colors.white, // Main background color
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.w300 : FontWeight.w300,
          ),
        ),
        onTap: () => _onSelectItem(index),
      ),
    );
  }
}
