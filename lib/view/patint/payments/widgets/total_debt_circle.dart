import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class TotalDebtCircle extends StatelessWidget {
  final int amount;
  const TotalDebtCircle({required this.amount, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primary, AppColors.secondaryGradient],
              ),
            ),
          ),
          Text(
            '${amount.toString()}\n ₺',
            textAlign: TextAlign.center,
            style: AppTextStyles.button.copyWith(
              fontSize: 20,
              color: AppColors.whiteFFFFFF,
            ),
          ),
        ],
      ),
    );
  }
}
