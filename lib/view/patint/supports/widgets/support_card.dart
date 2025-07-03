
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/patint/supports/controller/supports_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportCard extends StatelessWidget {
  final int index;
  const SupportCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<SupportsController>();
    final data = ctrl.supports[index];
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Get.toNamed(AppRoutes.chat, arguments: {
          'doctorName': data['name']!,
          'imagePath': data['image']!,
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.5),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    child: data['image']!.isNotEmpty
                        ? Image.asset(data['image']!, fit: BoxFit.cover)
                        : const Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.white54,
                          ),
                  ),
                ),
                Positioned(
                  top: -1,
                  right: -2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 2),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 1),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        data['name']!,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textA6A3B8,
                        ),
                      ),
                      Icon(Icons.more_vert, color: AppColors.textA6A3B8),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    data['datetime']!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textA6A3B8,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
