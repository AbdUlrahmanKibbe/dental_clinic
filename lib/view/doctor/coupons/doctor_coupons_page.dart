import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/coupons/controller/doctor_coupons_controller.dart';
import 'package:dental_clinic/view/doctor/coupons/widget/doctor_coupon_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';

class DoctorCouponsPage extends StatelessWidget {
  const DoctorCouponsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final DoctorCouponsController ctrl = Get.put(DoctorCouponsController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 250),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: BackButton(color: AppColors.white),
            title: Text('Kuponlar', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 16.h),

          // "Kupon Ekle" button with FadeInUp
          FadeInUp(
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: Size(double.infinity, 56.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () => Get.toNamed(AppRoutes.doctor_add_coupon),
                child: Text('Kupon Ekle', style: AppTextStyles.button),
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // List of coupons with staggered FadeInUp
          Expanded(
            child: Obx(() {
              final coupons = ctrl.coupons;
              if (coupons.isEmpty) {
                return Center(
                  child: FadeInUp(
                    duration: const Duration(milliseconds: 300),
                    child: Text('Hiç kupon yok', style: AppTextStyles.body),
                  ),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.only(bottom: 16.h),
                itemCount: coupons.length,
                itemBuilder: (_, idx) {
                  final coupon = coupons[idx];
                  return FadeInUp(
                    // stagger each card by 100ms
                    delay: Duration(milliseconds: 100 * idx),
                    duration: const Duration(milliseconds: 350),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: DoctorCouponCard(
                        coupon: coupon,
                        onDelete: () => ctrl.removeCoupon(idx),
                      ),
                    ),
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
