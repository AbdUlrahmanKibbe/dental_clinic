import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/notification/controller/doctor_notification_controller.dart';
import 'widgets/doctor_date_header.dart';
import 'widgets/doctor_notification_item.dart';
import 'package:dental_clinic/routes/app_routes.dart';

class DoctorNotificationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DoctorNotificationController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.primary,
            title: Text('Bildirimler', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),
      body: Column(
        children: [
          // ── صف الأزرار للتنقل بين الأدوار مع أنيميشن الــ Container ──
          FadeInUp(
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
              child: Obx(() {
                return Row(
                  children: List.generate(ctrl.roles.length, (i) {
                    final isSelected = ctrl.selectedIndex.value == i;
                    return Expanded(
                      child: FadeInUp(
                        duration: const Duration(milliseconds: 300),
                        delay: Duration(milliseconds: i * 50),
                        child: GestureDetector(
                          onTap: () => ctrl.changeRole(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 10.w),
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            decoration: BoxDecoration(
                              color:
                                  isSelected ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              ctrl.roles[i],
                              style: AppTextStyles.button.copyWith(
                                color:
                                    isSelected
                                        ? Colors.white
                                        : AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                );
              }),
            ),
          ),

          // ── قائمة الإشعارات حسب الدور المحدد ──
          Expanded(
            child: Obx(() {
              final entries = ctrl.currentNotificationsByDate.entries.toList();
              if (entries.isEmpty) {
                return Center(
                  child: Text('لا توجد إشعارات', style: AppTextStyles.body),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: entries.length,
                itemBuilder: (_, i) {
                  final date = entries[i].key;
                  final list = entries[i].value;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // تاريخ الفئة بانيميشن
                      FadeInUp(
                        duration: const Duration(milliseconds: 300),
                        child: DoctorDateHeader(dateText: date),
                      ),
                      // إشعارات اليوم بانيميشن لكل عنصر
                      ...list.map(
                        (n) => FadeInUp(
                          duration: const Duration(milliseconds: 350),
                          child: DoctorNotificationItem(
                            notification: n,
                            onTap:
                                () => Get.toNamed(
                                  AppRoutes.doctor_notification_detail,
                                ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
