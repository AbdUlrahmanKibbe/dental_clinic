import 'package:dental_clinic/view/doctor/patient_profile/controller/patient_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class ProfileTabBar extends StatelessWidget {
  final ValueChanged<int> onTab;
  const ProfileTabBar({required this.onTab, super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = ['Notlar', 'Hasta Bilgileri', 'Ödemeler'];
    final ctrl = Get.find<PatientProfileController>();

    return Obx(() {
      final idx = ctrl.selectedTab.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(tabs.length, (i) {
          final selected = i == idx;
          return GestureDetector(
            onTap: () => onTab(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 95,
              height: 48,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                boxShadow:
                    selected
                        ? [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ]
                        : null,
              ),
              // يوسّط النص عموديّاً وأفقياً
              child: Center(
                child: Text(
                  tabs[i],
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12,
                    height: 1,
                    letterSpacing: -0.24,
                    color: selected ? Colors.white : AppColors.textA6A3B8,
                  ),
                ),
              ),
            ),
          );
        }),
      );
    });
  }
}
