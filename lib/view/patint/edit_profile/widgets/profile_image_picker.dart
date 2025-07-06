import 'dart:io';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/patint/edit_profile/controller/edit_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

              // أيقونة الكاميرا
              Positioned(
                left: 43,
                top: 102,
                child: GestureDetector(
                  onTap: () {
                    // controller.pickFromGallery();
                  },
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Stack(
                      children: [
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
