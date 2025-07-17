import 'package:dental_clinic/view/doctor/add_coupon/controller/doctor_add_coupon_controller.dart';
import 'package:dental_clinic/view/doctor/add_coupon/widget/labeled_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';

import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class DoctorAddCouponPage extends StatelessWidget {
  const DoctorAddCouponPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: Size(375, 812));
    final ctrl = Get.put(DoctorAddCouponController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: BackButton(color: AppColors.white),
            title: Text('Kupon Ekle', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),
      body: Form(
        key: ctrl.formKey,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            SizedBox(height: 16.h),

            // ── حقل العنوان ──
            FadeInUp(
              delay: const Duration(milliseconds: 100),
              duration: const Duration(milliseconds: 300),
              child: LabeledTextField(
                label: 'Başlık',
                hint: 'Başlık',
                controller: ctrl.titleCtrl,
                validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
              ),
            ),

            // ── حقل تاريخ الانتهاء ──
            FadeInUp(
              delay: const Duration(milliseconds: 200),
              duration: const Duration(milliseconds: 300),
              child: LabeledTextField(
                label: 'Bitiş Tarihi',
                hint: 'Bitiş Tarihi',
                controller: ctrl.expiryDateCtrl,
                readOnly: true,
                onTap: () => ctrl.pickDate(context),
                validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
              ),
            ),

            // ── حقل السعر الطبيعي ──
            FadeInUp(
              delay: const Duration(milliseconds: 300),
              duration: const Duration(milliseconds: 300),
              child: LabeledTextField(
                label: 'Normal Fiyat',
                hint: 'Normal Fiyat',
                controller: ctrl.normalPriceCtrl,
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
              ),
            ),

            // ── حقل السعر المخفض ──
            FadeInUp(
              delay: const Duration(milliseconds: 400),
              duration: const Duration(milliseconds: 300),
              child: LabeledTextField(
                label: 'İndirimli Fiyat',
                hint: 'İndirimli Fiyat',
                controller: ctrl.discountedPriceCtrl,
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.isEmpty) ? 'مطلوب' : null,
              ),
            ),

            SizedBox(height: 24.h),

            // ── زر إضافة القسيمة ──
            FadeInUp(
              delay: const Duration(milliseconds: 500),
              duration: const Duration(milliseconds: 300),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: ElevatedButton(
                  onPressed: ctrl.addCoupon,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: Size(double.infinity, 56.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text('Kupon Ekle', style: AppTextStyles.button),
                ),
              ),
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
