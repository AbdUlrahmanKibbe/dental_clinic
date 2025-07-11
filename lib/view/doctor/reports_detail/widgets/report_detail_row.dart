import 'package:dental_clinic/view/doctor/reports_detail/controller/reports_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class ReportDetailRow extends StatelessWidget {
  final ReportDetailItem item;
  const ReportDetailRow({required this.item, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget _cell(String text, double width) => SizedBox(
          width: width,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        );

    Widget _status(String text, Color color) => Container(
          width: 80,
          height: 24,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: AppTextStyles.body.copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        );

    final statusColor =
        item.status == 'Yapıldı' ? AppColors.primary : AppColors.error;

    return Container(
      height: 40,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            _cell(item.date, 80),
            _cell(item.procedure, 100),
            _cell(item.cost, 80),
            _status(item.status, statusColor),
          ],
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
        ),
      ),
    );
  }
}
