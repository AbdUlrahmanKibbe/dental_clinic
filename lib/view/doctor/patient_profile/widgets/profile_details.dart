import 'package:dental_clinic/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class ProfileDetails extends StatelessWidget {
  final String name, phone, tcNo, heart, sugar, age;
  const ProfileDetails({
    required this.name,
    required this.phone,
    required this.tcNo,
    required this.heart,
    required this.sugar,
    required this.age,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        children: [
          _buildField(icon: Icons.person, label: 'İsim Soyisim', value: name),
          _buildField(
            icon: Icons.phone,
            label: 'Telefon Numarası',
            value: phone,
          ),
          _buildField(
            icon: Icons.credit_card,
            label: 'T.C Kimlik No',
            value: tcNo,
          ),
          _buildField(
            icon: Icons.favorite,
            label: 'Kalp rahatsızlığı',
            value: heart,
          ),
          _buildField(
            icon: Icons.opacity,
            label: 'Şeker Ve Diyabet',
            value: sugar,
          ),
          _buildField(icon: Icons.calendar_today, label: 'Yaş', value: age),
          const SizedBox(height: 32),
          _buildContinueButton(),
        ],
      ),
    );
  }
}

Widget _buildField({
  IconData? icon,
  required String label,
  required String value,
}) {
  return Container(
    width: double.infinity,
    height: 78,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(label, style: AppTextStyles.body.copyWith(color: AppColors.black)),
        const SizedBox(height: 10),
        // Value box with icon inside
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: AppColors.border),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: AppColors.textSecondary, size: 20),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  value,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                    letterSpacing: -0.11,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildContinueButton() {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () {
        Get.toNamed(AppRoutes.oralDiagnosis, arguments: {'editable': true});
      },
      child: Text(
        'Oral Diagnız',
        textAlign: TextAlign.center,
        style: AppTextStyles.body.copyWith(
          color: AppColors.white,
          fontSize: 16,
          letterSpacing: -0.24,
        ),
      ),
    ),
  );
}
