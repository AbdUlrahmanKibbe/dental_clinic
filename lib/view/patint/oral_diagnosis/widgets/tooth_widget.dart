// lib/view/patient/oral_diagnosis/widgets/tooth_widget.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import '../controller/oral_diagnosis_controller.dart';

class ToothWidget extends StatelessWidget {
  final int id;
  final bool isUpper;
  final double left, top;
  final Size size;
  final bool editable;       // ← جديد

  const ToothWidget({
    Key? key,
    required this.id,
    required this.isUpper,
    required this.left,
    required this.top,
    required this.size,
    this.editable = false,   // ← افتراضي مشاهدة فقط
  }) : super(key: key);

  static const _palette = <Color>[
    AppColors.primary,
    AppColors.secondaryGradient,
    Colors.white,
  ];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OralDiagnosisController>();

    return Positioned(
      left: left, top: top, width: size.width, height: size.height,
      child: GestureDetector(
        onTap: editable
            ? () => ctrl.toggleTooth(id, isUpper)
            : null,
        onLongPress: editable
            ? () async {
                final chosen = await showModalBottomSheet<Color>(
                  context: context,
                  builder: (_) => Container(
                    padding: const EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 12, runSpacing: 12,
                      children: _palette.map((c) {
                        return GestureDetector(
                          onTap: () => Navigator.of(context).pop(c),
                          child: Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black26),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                );
                if (chosen != null) ctrl.setToothColor(id, chosen);
              }
            : null,
        child: Obx(() {
          final custom = ctrl.customColors[id];
          if (custom != null) {
            return SvgPicture.asset(
              'assets/teeth/tooth$id.svg',
              color: custom, fit: BoxFit.contain,
            );
          }
          final selected = isUpper
            ? ctrl.selectedUpperTeeth.contains(id)
            : ctrl.selectedLowerTeeth.contains(id);
          final fill = selected
            ? (isUpper ? AppColors.primary : AppColors.secondaryGradient)
            : AppColors.white;
          return SvgPicture.asset(
            'assets/teeth/tooth$id.svg',
            color: fill, fit: BoxFit.contain,
          );
        }),
      ),
    );
  }
}
