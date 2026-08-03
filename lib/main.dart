import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:news_nest/utils/app_theme.dart';
import 'package:news_nest/views/home_screen.dart';
import 'package:news_nest/views/main_screen.dart';
import 'package:sizer/sizer.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,

          themeMode: ThemeMode.system,

            home: const MainScreen(),
        );
      },
    );
  }
}