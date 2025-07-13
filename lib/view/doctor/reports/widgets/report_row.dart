import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class ReportRow extends StatelessWidget {
  final Map<String, dynamic> data;
  const ReportRow({required this.data, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget _cell(String t, double w) => SizedBox(
      width: w,
      child: Text(
        t,
        textAlign: TextAlign.center,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textSecondary,
          fontSize: 12,
        ),
      ),
    );
    Widget _status(String t, Color c) => Container(
      width: 65,
      height: 24,
      decoration: BoxDecoration(
        color: c,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        t,
        style: AppTextStyles.body.copyWith(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return GestureDetector(
      onTap: () {
        Get.toNamed(
          AppRoutes.reportdetail,
          arguments: {
            'patient': data['patient'],
            'action' : data['action'],
            'price'  : data['price'],
            'status' : data['status'],
          },
        );
      },
      child: Container(
        height: 40,
        decoration: const ShapeDecoration(
          color: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              _cell(data['patient'], 80),
              const Spacer(),
              _cell(data['action'], 80),
              const Spacer(),
              _cell(data['price'], 80),
              const Spacer(),
              _status(data['status'], data['color']),
            ],
          ),
        ),
      ),
    );
  }
}
