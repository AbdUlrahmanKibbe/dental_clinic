import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import '../controller/assistants_controller.dart';

class AssistantsSearchField extends StatelessWidget {
  const AssistantsSearchField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AssistantsController>();
    return FadeInUp(
      duration: const Duration(milliseconds: 200),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: TextField(
          onTapOutside: (side) {
            FocusManager.instance.primaryFocus!.unfocus();
          },
          onChanged: ctrl.setQuery,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            icon: const Icon(Icons.search, color: AppColors.textA6A3B8),
            hintText: 'Ara...',
            hintStyle: AppTextStyles.inputHint,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
