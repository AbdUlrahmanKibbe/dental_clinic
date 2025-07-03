import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class EmailTextField extends StatelessWidget {
  final TextEditingController? controller;

  const EmailTextField({this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.greyF6F6F6,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'E-posta',
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
          ),
          TextField(
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            controller: controller,
            keyboardType: TextInputType.emailAddress,
            style: AppTextStyles.body,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.zero,
              hintText: 'ahmed@profsweb.com',
              hintStyle: AppTextStyles.body.copyWith(
                color: AppColors.textA6A3B8,
              ),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }
}
