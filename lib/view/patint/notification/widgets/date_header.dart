
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class DateHeader extends StatelessWidget {
  final String dateText;
  const DateHeader({Key? key, required this.dateText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, top: 28, bottom: 8),
      child: Text(
        dateText,
        style: AppTextStyles.subHeader.copyWith(
          fontSize: 17,
          color: AppColors.text898A8D,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}