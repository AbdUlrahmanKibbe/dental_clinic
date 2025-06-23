import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class TogglePaymentsButtons extends StatelessWidget {
  final bool showPending;
  final VoidCallback onPending;
  final VoidCallback onHistory;

  const TogglePaymentsButtons({
    required this.showPending,
    required this.onPending,
    required this.onHistory,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: showPending ? AppColors.primary : AppColors.whiteFFFFFF,
              borderRadius: BorderRadius.circular(8),
              border:
                  showPending
                      ? null
                      : Border.all(color: AppColors.primary, width: 1),
            ),
            child: TextButton(
              onPressed: onPending,
              child: Text(
                'Bekleyen Ödemeler',
                style: AppTextStyles.body.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color:
                      showPending ? AppColors.whiteFFFFFF : AppColors.primary,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Container(
            height: 47,
            decoration: BoxDecoration(
              color: showPending ? AppColors.whiteFFFFFF : AppColors.primary,
              borderRadius: BorderRadius.circular(8),
              border:
                  showPending
                      ? Border.all(color: AppColors.primary, width: 1)
                      : null,
            ),
            child: TextButton(
              onPressed: onHistory,
              child: Text(
                'Geçmiş Ödemeler',
                style: AppTextStyles.body.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color:
                      showPending ? AppColors.primary : AppColors.whiteFFFFFF,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
