// lib/doctor/patient_profile/widgets/payments_details.dart

import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class PaymentsDetails extends StatelessWidget {
  const PaymentsDetails({super.key});

  static const List<Map<String, dynamic>> rows = [
    {
      'tooth': 'Diş 27',
      'action': 'Çekim',
      'price': '12.000',
      'color': AppColors.primary,
      'status': 'Yapıldı',
    },
    {
      'tooth': 'Diş 17',
      'action': 'Dolgu',
      'price': '12.000',
      'color': AppColors.error,
      'status': 'Yapılmadı',
    },
    {
      'tooth': 'Diş 14',
      'action': 'Dolgu',
      'price': '12.000',
      'color': AppColors.primary,
      'status': 'Yapıldı',
    },
    {
      'tooth': 'Diş 17',
      'action': 'Dolgu',
      'price': '12.000',
      'color': AppColors.error,
      'status': 'Yapılmadı',
    },
    {
      'tooth': 'Diş 14',
      'action': 'Dolgu',
      'price': '12.000',
      'color': AppColors.primary,
      'status': 'Yapıldı',
    },
  ];

  Widget buildRow(Map<String, dynamic> data) {
    return Column(
      children: [
        Container(
          height: 35,
          decoration: const ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Text(
                    data['tooth'],
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 52,
                  child: Text(
                    data['action'],
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 52,
                  child: Text(
                    data['price'],
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  width: 65,
                  height: 21,
                  decoration: BoxDecoration(
                    color: data['color'],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    data['status'],
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(height: 1, color: AppColors.divider),
        const SizedBox(height: 8),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 46, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  for (final title in ['Diş', 'İşlem', 'Fiyat', 'Durum']) ...[
                    SizedBox(
                      width: 40,
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    if (title != 'Durum') const Spacer(),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...rows.map(buildRow),
        ],
      ),
    );
  }
}
