import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class ReportsHeader extends StatelessWidget {
  const ReportsHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const columns = [
      {'title': 'Hasta ismi', 'width': 80.0},
      {'title': 'İşlem', 'width': 100.0},
      {'title': 'Fiyat', 'width': 80.0},
      {'title': 'Durum', 'width': 80.0},
    ];

    return SizedBox(
      height: 24,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            for (var col in columns) ...[
              SizedBox(
                width: col['width'] as double,
                child: Text(
                  col['title'] as String,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (col != columns.last) const Spacer(),
            ],
          ],
        ),
      ),
    );
  }
}
