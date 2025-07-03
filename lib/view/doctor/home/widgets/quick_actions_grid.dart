import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/home/controller/doctor_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class QuickActionsGrid extends GetView<DoctorHomeController> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInUpBig(
          duration: const Duration(milliseconds: 250),
          child: Text(
            'Sık Kullanılan Pencereler',
            style: TextStyle(
              color: AppColors.darkGray,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 0,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: List.generate(controller.quickActions.length, (index) {
            final action = controller.quickActions[index];
            final delay = Duration(milliseconds: 300 + index * 50);
            return FadeInUpBig(
              duration: delay,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => controller.onQuickActionTap(action),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: ShapeDecoration(
                        color: AppColors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(9999)),
                        ),
                        shadows: const [
                          BoxShadow(
                            color: Color(0x050F172A),
                            blurRadius: 16,
                            offset: Offset(0, 8),
                          ),
                          BoxShadow(
                            color: Color(0x070F172A),
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/${action['svg']}',
                          width: 24,
                          height: 24,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    action['label'],
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: const Color(0xFF4B5563),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}
