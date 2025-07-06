import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class TaskItem extends StatelessWidget {
  final String name;
  final String title;
  final String date;
  final String avatar;
  final VoidCallback? onTap;      // ← جديد

  const TaskItem({
    Key? key,
    required this.name,
    required this.title,
    required this.date,
    required this.avatar,
    this.onTap,                  // ← جديد
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(                // ← غلّفنا بالـ InkWell
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 193,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            shadows: [
              BoxShadow(
                color: const Color(0x1AC3CBD6),
                blurRadius: 58,
                offset: const Offset(0, 6),
                spreadRadius: 0,
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ——— السطر الأول: صورة + اسم + سهم
              Row(
                children: [
                  CircleAvatar(radius: 32, backgroundImage: AssetImage(avatar)),
                  const SizedBox(width: 22),
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textA6A3B8),
                ],
              ),

              const SizedBox(height: 26),
              const Divider(height: 1, thickness: 1, color: AppColors.divider),

              const SizedBox(height: 14),
              // ——— تحت الديفايدر: العنوان والتاريخ على صفين
              Row(
                children: [
                  // عمود العنوان
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Başlık',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textA6A3B8,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // عمود التاريخ
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tarih',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textA6A3B8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
