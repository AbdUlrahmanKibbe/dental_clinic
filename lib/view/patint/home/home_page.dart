import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/patint/home/controller/home_controller.dart';
import 'package:dental_clinic/view/patint/home/widgets/gradient_background.dart';
import 'package:dental_clinic/view/patint/home/widgets/home_header.dart';
import 'package:dental_clinic/view/patint/home/widgets/action_button.dart';
import 'package:dental_clinic/view/patint/home/widgets/patient_home_app_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctl = Get.put(HomeController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GradientBackground(),
          ),

          Column(
            children: [
              RepaintBoundary(
                child: FadeInUpBig(
                  duration: const Duration(milliseconds: 200),
                  child:  PatientHomeAppBar(),
                ),
              ),

              SizedBox(height: 16.h),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RepaintBoundary(
                      child: FadeInUpBig(
                        duration: const Duration(milliseconds: 200),
                        child:  HomeHeader(),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    FadeInUpBig(
                      duration: const Duration(milliseconds: 250),
                      child: Obx(
                        () => Text(
                          ctl.statusText.value,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textA6A3B8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              RepaintBoundary(
                child: FadeInUpBig(
                  duration: const Duration(milliseconds: 300),
                  child: const ActionButton(),
                ),
              ),

              SizedBox(height: 23.h),
            ],
          ),
        ],
      ),
    );
  }
}
