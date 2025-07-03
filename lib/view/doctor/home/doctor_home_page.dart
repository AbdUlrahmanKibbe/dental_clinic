import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/doctor/home/controller/doctor_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/quick_actions_grid.dart';
import 'widgets/today_section.dart';

class DoctorHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorHomeController());

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          FadeInUpBig(
            duration: const Duration(milliseconds: 200),
            child: HomeAppBar(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              children: [QuickActionsGrid(), TodaySection()],
            ),
          ),
        ],
      ),
    );
  }
}
