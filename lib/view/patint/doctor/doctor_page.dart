import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'controller/doctor_controller.dart';
import 'widgets/specialist_section.dart';

class DoctorPage extends StatelessWidget {
  const DoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DoctorController());

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: BackButton(color: AppColors.white),
            title: Text('Randevularım', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              children: [
                FadeInUpBig(
                  duration: const Duration(milliseconds: 250),
                  child: const SizedBox(height: 20),
                ),

                FadeInUpBig(
                  duration: const Duration(milliseconds: 300),
                  child: const SpecialistSection(),
                ),

                FadeInUpBig(
                  duration: const Duration(milliseconds: 350),
                  child: const SizedBox(height: 44),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
