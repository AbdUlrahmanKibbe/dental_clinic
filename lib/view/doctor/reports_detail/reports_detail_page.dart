import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/reports_detail/controller/reports_detail_controller.dart';
import 'package:dental_clinic/view/doctor/reports_detail/widgets/report_detail_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'widgets/report_detail_header.dart';

class ReportDetailPage extends StatelessWidget {
  const ReportDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ReportDetailController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: SlideInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            title: Text(
              'Ahmed Hafız',
              style: AppTextStyles.header.copyWith(color: Colors.white),
            ),
            centerTitle: true,
            leading: const BackButton(color: Colors.white),
            actions: [
              IconButton(
                icon: const Icon(Icons.person, color: Colors.white),
                onPressed: () {
                  Get.toNamed(AppRoutes.patientProfile);
                },
              ),
            ],
          ),
        ),
      ),

      body: Obx(() {
        final list = ctrl.items;
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          itemCount: list.length + 1, // +1 للـ header
          separatorBuilder: (_, idx) {
            // تفصل بعد الهيدر أو بين الصفوف
            if (idx == 0) return const SizedBox(height: 10);
            return const Divider(
              color: AppColors.divider,
              height: 16,
              thickness: 1.5,
            );
          },
          itemBuilder: (_, idx) {
            if (idx == 0) {
              // الهيدر
              return FadeInUp(
                duration: const Duration(milliseconds: 300),
                child: const ReportDetailHeader(),
              );
            }
            final item = list[idx - 1];
            return FadeInUp(
              duration: Duration(milliseconds: 300 + (idx * 50)),
              child: ReportDetailRow(item: item),
            );
          },
        );
      }),
    );
  }
}
