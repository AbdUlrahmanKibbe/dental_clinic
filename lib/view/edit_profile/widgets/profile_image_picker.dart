import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/edit_profile_controller.dart';

class ProfileImagePicker extends GetView<EditProfileController> {
  const ProfileImagePicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 121,
          height: 144,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: Obx(() {
                  final path = controller.profileImage.value;
                  return Container(
                    width: 121,
                    height: 121,
                    decoration: ShapeDecoration(
                      image: DecorationImage(
                        image:
                            path.isNotEmpty
                                ? FileImage(File(path))
                                : const AssetImage(
                                      'assets/images/img_profile1.png',
                                    )
                                    as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x0C209F85),
                          blurRadius: 4,
                          offset: Offset(3, 4),
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                  );
                }),
              ),

              // أيقونة الكاميرا داخل شكل دائري
              Positioned(
                left: 43,
                top: 102,
                child: GestureDetector(
                  onTap: () {
                    // لو حبيت تضيف اختيار صورة من المعرض
                  },
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Stack(
                      children: [
                        // الدائرة الخلفية
                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: ShapeDecoration(
                              color: AppColors.primary,
                              shape: const OvalBorder(
                                side: BorderSide(
                                  width: 2,
                                  color: AppColors.whiteFFFFFF,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // أيقونة الكاميرا داخل الدائرة
                        const Positioned(
                          left: 9,
                          top: 9,
                          child: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: AppColors.whiteFFFFFF,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
