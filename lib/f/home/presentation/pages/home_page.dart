import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:car_parts_store/f/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/header_widget.dart';
import '../widgets/search_input_field.dart';
import '../widgets/specialist_list.dart';
import '../widgets/service_list.dart';
import '../widgets/available_doctor_list.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                const HeaderWidget(),
                SizedBox(height: 27.h),
                const SearchInputField(),
                SizedBox(height: 27.h),
                Text('Specialist', style: AppTextStyles.subHeader),
                SizedBox(height: 11.h),
                const SpecialistList(),
                SizedBox(height: 27.h),
                const ServiceList(),
                SizedBox(height: 27.h),
                Text('Available Doctor', style: AppTextStyles.subHeader),
                SizedBox(height: 11.h),
                const AvailableDoctorList(),
                SizedBox(height: 44.h), // مساحة تحت لتفادي تغطية البوتوم ناف
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
