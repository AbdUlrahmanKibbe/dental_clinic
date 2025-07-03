import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; // ← استيراد الحزمة
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'controller/coupons_controller.dart';
import 'widgets/coupon_card.dart';

class CouponsPage extends GetView<CouponsController> {
  const CouponsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // التأكد من تحميل الكنترولر
    Get.put(CouponsController());

    return Scaffold(
      backgroundColor: AppColors.background,

      // 1️⃣ AppBar بحركة دخول من الأعلى
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            title: Text(
              'Kuponlar',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Obx(() {
            final list = controller.coupons;
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, idx) {
                // كل بطاقة تتأخر عن سابقتها بمقدار 50ms
                final delay = 250 + idx * 50;
                return FadeInUpBig(
                  duration: Duration(milliseconds: delay),
                  child: CouponCard(coupon: list[idx]),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
