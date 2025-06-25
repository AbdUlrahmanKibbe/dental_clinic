
import 'package:dental_clinic/view/oral_diagnosis/controller/oral_diagnosis_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class ToothWidget extends StatelessWidget {
  final int id;
  final bool isUpper;
  final double left, top;
  final Size size;

  const ToothWidget({
    required this.id,
    required this.isUpper,
    required this.left,
    required this.top,
    required this.size,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OralDiagnosisController>();

    return Positioned(
      left: left,
      top: top,
      width: size.width,
      height: size.height,
      child: GestureDetector(
        onTap: () => ctrl.toggleTooth(id, isUpper),
        child: Obx(() {
          final selected =
              isUpper
                  ? ctrl.selectedUpperTeeth.contains(id)
                  : ctrl.selectedLowerTeeth.contains(id);

          final Color fillColor =
              selected
                  ? (isUpper ? AppColors.primary : AppColors.secondaryGradient)
                  : AppColors.white;

          return SvgPicture.asset(
            'assets/teeth/tooth$id.svg',
            color: fillColor,
            fit: BoxFit.contain,
          );
        }),
      ),
    );
  }
}
