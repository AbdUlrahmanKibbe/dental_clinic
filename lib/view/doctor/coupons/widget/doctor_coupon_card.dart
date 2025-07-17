import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCouponCard extends StatelessWidget {
  final Map<String, String> coupon;
  final VoidCallback onDelete;

  const DoctorCouponCard({
    Key? key,
    required this.coupon,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان القسيمة
          Text(
            coupon['title'] ?? '',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16.sp,
            ),
          ),

          SizedBox(height: 12.h),

          // Divider عادي
          Divider(color: AppColors.divider, thickness: 1, height: 1),

          SizedBox(height: 12.h),

          // صف التفاصيل والأسعار
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn('Bitiş Tarihi', coupon['expiryDate'] ?? ''),
              _infoColumn('Normal Fiyat', coupon['normalPrice'] ?? ''),
              _infoColumn('İndirimli Fiyat', coupon['discountedPrice'] ?? ''),
              TextButton(
                onPressed: onDelete,
                style: TextButton.styleFrom(
                  side: BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  minimumSize: Size(65.w, 34.h),
                  padding: EdgeInsets.zero,
                ),
                child: Text(
                  'Sil',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primary,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.subHeader.copyWith(
            fontSize: 11.sp,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: AppTextStyles.body.copyWith(
            fontSize: 12.sp,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
