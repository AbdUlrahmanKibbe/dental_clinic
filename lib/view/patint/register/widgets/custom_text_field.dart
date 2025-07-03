import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextField extends StatelessWidget {
  final String iconSvgPath;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final bool obscureText;

  final String? suffixIconSvgPath;

  const CustomTextField({
    required this.iconSvgPath,
    required this.label,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIconSvgPath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: SvgPicture.asset(iconSvgPath, color: AppColors.textA6A3B8),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: AppTextStyles.body.copyWith(color: AppColors.text898A8D),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus!.unfocus();
          },
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.body.copyWith(color: AppColors.textA6A3B8),
            suffixIcon:
                suffixIconSvgPath == null
                    ? null
                    : SizedBox(
                      width: 19,
                      height: 13,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 24),
                        child: SvgPicture.asset(
                          suffixIconSvgPath!,
                          color: AppColors.textA6A3B8,
                        ),
                      ),
                    ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textA6A3B8),
            ),
          ),
        ),
      ],
    );
  }
}
