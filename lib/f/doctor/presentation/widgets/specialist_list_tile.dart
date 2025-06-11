// lib/f/doctor/presentation/widgets/specialist_list_tile.dart

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../data/models/doctor_model.dart';

class SpecialistListTile extends StatelessWidget {
  final DoctorModel doctor;
  const SpecialistListTile({Key? key, required this.doctor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 78,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        shadows: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          //  const SizedBox(width: 12), // مسافة من اليسار
          // داخل SpecialistListTile، استبدل الـ Container الحالي بصندوق Stack:
          Stack(
            clipBehavior: Clip.none,
            children: [
              // البطاقة الخلفية مع الصورة
              Container(
                width: 64,
                height: 64,
                margin: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withOpacity(0.5),
                    ],
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.zero, // الزاوية العلوية اليمنى مربعة
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.zero,
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    doctor.imagePath,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
              ),

              // الدائرة الصغيرة في الزاوية العلوية اليمنى
              Positioned(
                top: 3, // تسحب الدائرة للخارج قليلًا
                right: 2,
                child: Container(
                  width: 18, // حجم الدائرة
                  height: 18,
                  decoration: BoxDecoration(
                    color: AppColors.primary, // لون الخلفية (أبيض)
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:
                          AppColors.whiteFFFFFF, // يمكنك استخدام لون آخر للإطار
                      width: 3,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      doctor.name,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 17,
                        color: AppColors.textA6A3B8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.more_vert, color: AppColors.textA6A3B8),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(Icons.star, size: 15, color: AppColors.yellowFFFEC4),
                    const SizedBox(width: 4),
                    Text(
                      doctor.rating != null
                          ? '${doctor.rating!.toStringAsFixed(1)} (${doctor.reviews ?? 0} Reviews)'
                          : '${doctor.reviews ?? 0} Reviews',
                      style: AppTextStyles.body.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textA6A3B8,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${doctor.specialty} - ${doctor.hospital}',
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textA6A3B8,
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
