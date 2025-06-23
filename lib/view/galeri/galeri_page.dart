import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class GaleriPage extends StatelessWidget {
  const GaleriPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: AppColors.white),
        title: Text(
          'Galeri',
          style: AppTextStyles.header.copyWith(color: AppColors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
    );
  }
}
