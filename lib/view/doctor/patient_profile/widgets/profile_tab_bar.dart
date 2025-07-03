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
    return Obx(() {
      final idx = Get.find<PatientProfileController>().selectedTab.value;
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(tabs.length, (i) {
          final selected = i == idx;
          return GestureDetector(
            onTap: () => onTab(i),
            child: Container(
              width: 95,
              height: 48,
              child: Stack(
                children: [
                  // الخلفية
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 95,
                      height: 48,
                      decoration: ShapeDecoration(
                        color: selected ? AppColors.primary : AppColors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // النص في المنتصف تقريباً
                  Positioned(
                    left: (95 - _textWidth(tabs[i], context)) / 2,
                    top: 14,
                    child: Text(
                      tabs[i],
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        color: selected ? Colors.white : AppColors.textA6A3B8,
                        fontSize: 12,
                        height: 1,
                        letterSpacing: -0.24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      );
    });
  }

  double _textWidth(String text, BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.body.copyWith(fontSize: 12),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.size.width;
  }
}




