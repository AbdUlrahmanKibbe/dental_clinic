// lib/view/profile/widgets/profile_header.dart

import 'package:car_parts_store/core/constants/app_colors.dart';
import 'package:car_parts_store/core/constants/app_text_styles.dart';
import 'package:car_parts_store/view/edit_profile/edit_profile_page.dart';
import 'package:car_parts_store/view/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ProfileController>();

    return Column(
      children: [
        const SizedBox(height: 24),
        const SizedBox(
          width: 80,
          height: 80,
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/images/img_profile.png'),
            backgroundColor: Colors.transparent,
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () {
            // Navigate to Edit Profile page
            Get.to(() => const EditProfilePage());
          },
          child: Container(
            width: 145,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: ShapeDecoration(
              color: AppColors.whiteFFFFFF,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 1, color: Color(0xFF4E3E34)),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              'Profili Düzenle',
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: const Color(0xFF4E3E34),
                fontSize: 14,
                letterSpacing: 0.20,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
