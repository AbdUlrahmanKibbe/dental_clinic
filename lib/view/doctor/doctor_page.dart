import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/doctor_controller.dart';
import 'widgets/specialist_section.dart';

class DoctorPage extends StatelessWidget {
  const DoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DoctorController());
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: BackButton(color: AppColors.white),
        title: Text('Randevularım', style: AppTextStyles.header),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              children: const [
                SizedBox(height: 20),
                SpecialistSection(),
                SizedBox(height: 44),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
