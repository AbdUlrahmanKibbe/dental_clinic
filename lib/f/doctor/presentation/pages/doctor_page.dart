// presentation/pages/doctor_page.dart

import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:car_parts_store/f/core/constants/app_text_styles.dart';
import 'package:car_parts_store/f/doctor/presentation/controllers/doctor_controller.dart';
import 'package:car_parts_store/f/doctor/presentation/widgets/aria_dropdown.dart';
import 'package:car_parts_store/f/doctor/presentation/widgets/specialist_section.dart';
import 'package:car_parts_store/f/home/presentation/widgets/available_doctor_list.dart';
import 'package:car_parts_store/f/home/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:car_parts_store/f/home/presentation/widgets/search_input_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class DoctorPage extends GetView<DoctorController> {
  const DoctorPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: BackButton(color: AppColors.white),
        title: AriaDropdown(),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const SearchInputField(),
                const SizedBox(height: 16),
                SpecialistSection(),
                const SizedBox(height: 8),
                Text('Available Doctor', style: AppTextStyles.subHeader),
                SizedBox(height: 12),
                AvailableDoctorList(),
                SizedBox(height: 44),
                // AvailableSection(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
