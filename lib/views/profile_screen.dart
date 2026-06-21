import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 5.w,
            vertical: 2.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Profile",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 4.h),

              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text("Theme"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),

              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text("Notifications"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),

              ListTile(
                leading: const Icon(Icons.category_outlined),
                title: const Text("Categories"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),

              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text("About App"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}