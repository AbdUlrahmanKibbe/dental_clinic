
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/routes/app_pages.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.background,
            primaryColor: AppColors.primary,
            fontFamily: 'Nunito',
          ),
          initialRoute: AppRoutes.authWelcome,
          getPages: AppPages.routes, 
        );
      },
    );
  }
}