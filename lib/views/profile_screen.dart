import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_nest/views/about_app_screen.dart';
import 'package:news_nest/views/category_selection_screen.dart';
import 'package:sizer/sizer.dart';
import '../controllers/home_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _getCountryName(String code) {
    switch (code) {
      case 'in': return 'India';
      case 'us': return 'United States';
      case 'gb': return 'United Kingdom';
      case 'ca': return 'Canada';
      case 'au': return 'Australia';
      default: return 'India';
    }
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'en': return 'English';
      case 'hi': return 'Hindi';
      default: return 'English';
    }
  }

  void _showCountryDialog(BuildContext context, HomeController controller) {
    final countries = {
      'in': 'India',
      'us': 'United States',
      'gb': 'United Kingdom',
      'ca': 'Canada',
      'au': 'Australia',
    };

    Get.defaultDialog(
      title: "Select Country",
      content: SizedBox(
        width: 80.w,
        child: Column(
          children: countries.entries.map((entry) {
            return ListTile(
              title: Text(entry.value),
              trailing: controller.selectedCountry.value == entry.key
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                controller.updateCountry(entry.key);
                Get.back();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, HomeController controller) {
    final languages = {
      'en': 'English',
      'hi': 'Hindi',
    };

    Get.defaultDialog(
      title: "Select Language",
      content: SizedBox(
        width: 80.w,
        child: Column(
          children: languages.entries.map((entry) {
            return ListTile(
              title: Text(entry.value),
              trailing: controller.selectedLanguage.value == entry.key
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                controller.updateLanguage(entry.key);
                Get.back();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    Get.defaultDialog(
      title: "Select Theme",
      content: SizedBox(
        width: 80.w,
        child: Column(
          children: [
            ListTile(
              title: const Text("Light"),
              onTap: () {
                Get.changeThemeMode(ThemeMode.light);
                Get.back();
              },
            ),
            ListTile(
              title: const Text("Dark"),
              onTap: () {
                Get.changeThemeMode(ThemeMode.dark);
                Get.back();
              },
            ),
            ListTile(
              title: const Text("System Default"),
              onTap: () {
                Get.changeThemeMode(ThemeMode.system);
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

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
                leading: const Icon(Icons.public),
                title: const Text("Country"),
                subtitle: Obx(() => Text(_getCountryName(controller.selectedCountry.value))),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showCountryDialog(context, controller),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text("Language"),
                subtitle: Obx(() => Text(_getLanguageName(controller.selectedLanguage.value))),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showLanguageDialog(context, controller),
              ),
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text("Theme"),
                subtitle: Text(isDarkMode ? "Dark" : "Light"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showThemeDialog(context),
              ),
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text("Notifications"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
              ListTile(
                leading: const Icon(Icons.category_outlined),
                title: const Text("Categories"),
                subtitle: Obx(() => Text(
                  controller.selectedCategoriesText,
                  style: TextStyle(fontSize: 14.sp),
                )),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Get.to(() => const CategorySelectionScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text("About App"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Get.to(() => const AboutAppScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
