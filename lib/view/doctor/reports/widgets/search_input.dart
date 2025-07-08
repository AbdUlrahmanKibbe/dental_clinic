import 'package:dental_clinic/view/doctor/reports/controllers/reports_controller.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class SearchInput extends StatelessWidget {
  final ReportsController ctrl;
  const SearchInput({required this.ctrl, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 250),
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
          controller: ctrl.searchController,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            icon: const Icon(Icons.search, color: AppColors.textA6A3B8),
            hintText: 'Hasta Ara...',
            hintStyle: AppTextStyles.inputHint,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
