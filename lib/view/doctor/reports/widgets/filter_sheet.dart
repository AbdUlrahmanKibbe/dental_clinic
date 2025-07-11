import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/reports/widgets/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void showFilterSheet(BuildContext context) {
  int selectedIndex = 2;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 32.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // المؤشر العلوي
                Container(
                  width: 36.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 16.h),
                  decoration: BoxDecoration(
                    color: AppColors.grey200,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // العنوان
                Text(
                  'Filtrele',
                  style: AppTextStyles.body.copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),

                SizedBox(height: 24.h),

                // زر اختيار التاريخ
                InkWell(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                  // داخل onTap للـ InkWell
                  onTap: () {
                    showDatePickerDialog(
                      context,
                      onRangeSelected: (start, end) {
                        Navigator.of(context).pop();
                      },
                    );
                  },

                  child: Container(
                    width: 234.w,
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: AppColors.selectedBg,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 20,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'Tarih aralığı seç',
                          style: AppTextStyles.body.copyWith(
                            fontSize: 18.sp,
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 28.h),

                // خيارات الفلترة
                ...List.generate(4, (index) {
                  const labels = [
                    'Gün Sonu Raporu',
                    'Yarım Kalan Tedaviler',
                    'Tamamlanmış Tedaviler',
                    'Ödemesi Tamamlanmamış Tedaviler',
                  ];

                  return Theme(
                    data: Theme.of(context).copyWith(
                      unselectedWidgetColor: AppColors.black,
                      radioTheme: RadioThemeData(
                        fillColor: MaterialStateProperty.all(AppColors.black),
                        visualDensity: VisualDensity.standard,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    child: RadioListTile<int>(
                      value: index,
                      groupValue: selectedIndex,
                      onChanged: (val) => setState(() => selectedIndex = val!),
                      contentPadding: EdgeInsets.zero,
                      activeColor: AppColors.primary,
                      visualDensity: const VisualDensity(
                        horizontal: -3,
                        vertical: -3,
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        labels[index],
                        style: AppTextStyles.body.copyWith(
                          fontSize: 15.sp,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }),

                SizedBox(height: 24.h),

                // زر الفلترة
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.reportdetail);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Filtrele',
                      style: AppTextStyles.button.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
